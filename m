From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: 2.16.3 -> 2.17.1
Date: Thu, 26 Jun 2025 15:22:15 +0000
Message-ID: <420266.c3008874396@nixpkgs.nixlore.dev>
In-Reply-To: <420266@nixpkgs.nixlore.dev>
References: <420266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420266#issuecomment-3008874396
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420266`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/15905493634

---
### `x86_64-linux` (sandbox = true)

  :x: 2 packages failed to build:

- paperless-ngx
- paperless-ngx.dist

---

Error logs: `x86_64-linux`

paperless-ngx
<pre>6.10s call     src/documents/tests/test_management_consumer.py::TestConsumer::test_consume_file_busy
6.09s call     src/documents/tests/test_api_status.py::TestSystemStatus::test_system_status_index_ok
6.08s call     src/documents/tests/test_api_status.py::TestSystemStatus::test_system_status_index_error
6.08s call     src/documents/tests/test_management_consumer.py::TestConsumer::test_consume_file_invalid_ext
6.08s call     src/documents/tests/test_api_status.py::TestSystemStatus::test_system_status_classifier_ok
6.08s call     src/documents/tests/test_management_consumer.py::TestConsumerRecursive::test_consume_file_invalid_ext
6.07s call     src/documents/tests/test_management_consumer.py::TestConsumerRecursive::test_consume_file_busy
6.07s call     src/documents/tests/test_api_status.py::TestSystemStatus::test_system_status_classifier_error
6.07s call     src/documents/tests/test_api_status.py::TestSystemStatus::test_system_status_sanity_check_error
6.06s call     src/documents/tests/test_api_status.py::TestSystemStatus::test_system_status_redis_socket
6.06s call     src/documents/tests/test_api_status.py::TestSystemStatus::test_system_status_sanity_check_ok
6.06s call     src/documents/tests/test_api_status.py::TestSystemStatus::test_system_status_classifier_warning
6.06s call     src/documents/tests/test_api_status.py::TestSystemStatus::test_system_status_sanity_check_warning
5.78s call     src/documents/tests/test_migration_tag_colors.py::TestMigrateTagColor::testMimeTypesMigrated
5.60s call     src/documents/tests/test_barcodes.py::TestAsnBarcode::test_scan_file_for_qrcode_with_upscale
5.55s call     src/documents/tests/test_management_consumer.py::TestConsumerPolling::test_consume_file
=========================== short test summary info ============================
FAILED src/paperless/tests/test_views.py::test_favicon_view - AssertionError: assert b'\x00\x00\x0...END\xaeB`\x82' == b'FAKE ICON DATA'
FAILED src/paperless/tests/test_views.py::test_favicon_view_missing_file - assert 200 == 404
2 failed, 1209 passed, 13 skipped, 81 warnings in 281.43s (0:04:41)</pre>

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- paperless-ngx
- paperless-ngx.dist
