import XCTest
import TelegramPresentationData

final class NightScheduleTests: XCTestCase {
    func testSameDay() {
        XCTAssertFalse(nightScheduleContains(3599, from: 3600, to: 7200))
        XCTAssertTrue(nightScheduleContains(3600, from: 3600, to: 7200))
        XCTAssertTrue(nightScheduleContains(7199, from: 3600, to: 7200))
        XCTAssertFalse(nightScheduleContains(7200, from: 3600, to: 7200))
    }

    func testOvernight() {
        XCTAssertTrue(nightScheduleContains(79200, from: 79200, to: 32400))
        XCTAssertTrue(nightScheduleContains(0, from: 79200, to: 32400))
        XCTAssertFalse(nightScheduleContains(32400, from: 79200, to: 32400))
        XCTAssertFalse(nightScheduleContains(43200, from: 79200, to: 32400))
    }

    func testEmptyInterval() {
        XCTAssertFalse(nightScheduleContains(0, from: 0, to: 0))
        XCTAssertFalse(nightScheduleContains(3600, from: 0, to: 0))
    }
}
