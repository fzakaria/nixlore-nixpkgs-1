From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nats-server: 2.11.3 -> 2.11.4
Date: Wed, 28 May 2025 13:29:12 +0000
Message-ID: <409879.c2916366064@nixpkgs.nixlore.dev>
In-Reply-To: <409879@nixpkgs.nixlore.dev>
References: <409879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409879#issuecomment-2916366064
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 409879`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/15299715190

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 5 packages built:

- nats-server
- python312Packages.nats-py
- python312Packages.nats-py.dist
- python313Packages.nats-py
- python313Packages.nats-py.dist

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 5 packages built:

- nats-server
- python312Packages.nats-py
- python312Packages.nats-py.dist
- python313Packages.nats-py
- python313Packages.nats-py.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.nats-py
- python312Packages.nats-py.dist
- python313Packages.nats-py
- python313Packages.nats-py.dist

  :white_check_mark: 1 package built:

- nats-server

---

Error logs: `x86_64-darwin`

python312Packages.nats-py
<pre>FAILED tests/test_js.py::ObjectStoreTest::test_object_big_files - TimeoutError
FAILED tests/test_js.py::ObjectStoreTest::test_object_list - TimeoutError
FAILED tests/test_js.py::ObjectStoreTest::test_object_multi_files - TimeoutError
FAILED tests/test_js.py::ObjectStoreTest::test_object_watch - TimeoutError
FAILED tests/test_js.py::ConsumerReplicasTest::test_number_of_consumer_replicas - TimeoutError
FAILED tests/test_js.py::AccountLimitsTest::test_account_limits - TimeoutError
FAILED tests/test_js.py::V210FeaturesTest::test_fetch_pull_subscribe_bind - TimeoutError
FAILED tests/test_js.py::V210FeaturesTest::test_stream_compression - TimeoutError
FAILED tests/test_js.py::V210FeaturesTest::test_stream_consumer_metadata - TimeoutError
FAILED tests/test_js.py::V210FeaturesTest::test_subject_transforms - TimeoutError
FAILED tests/test_js.py::BadStreamNamesTest::test_add_stream_invalid_names - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_add_service - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_custom_queue_group - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_custom_queue_group_multiple_responses - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_groups - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_monitoring_handlers - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_request_respond - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_service_basics - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_service_stats - TimeoutError
==== 144 failed, 30 passed, 17 skipped, 20 deselected in 3989.33s (1:06:29) ====</pre>

python313Packages.nats-py
<pre>FAILED tests/test_js.py::ObjectStoreTest::test_object_big_files - TimeoutError
FAILED tests/test_js.py::ObjectStoreTest::test_object_list - TimeoutError
FAILED tests/test_js.py::ObjectStoreTest::test_object_multi_files - TimeoutError
FAILED tests/test_js.py::ObjectStoreTest::test_object_watch - TimeoutError
FAILED tests/test_js.py::ConsumerReplicasTest::test_number_of_consumer_replicas - TimeoutError
FAILED tests/test_js.py::AccountLimitsTest::test_account_limits - TimeoutError
FAILED tests/test_js.py::V210FeaturesTest::test_fetch_pull_subscribe_bind - TimeoutError
FAILED tests/test_js.py::V210FeaturesTest::test_stream_compression - TimeoutError
FAILED tests/test_js.py::V210FeaturesTest::test_stream_consumer_metadata - TimeoutError
FAILED tests/test_js.py::V210FeaturesTest::test_subject_transforms - TimeoutError
FAILED tests/test_js.py::BadStreamNamesTest::test_add_stream_invalid_names - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_add_service - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_custom_queue_group - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_custom_queue_group_multiple_responses - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_groups - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_monitoring_handlers - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_request_respond - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_service_basics - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_service_stats - TimeoutError
==== 144 failed, 30 passed, 17 skipped, 20 deselected in 4000.53s (1:06:40) ====</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.nats-py
- python312Packages.nats-py.dist
- python313Packages.nats-py
- python313Packages.nats-py.dist

  :white_check_mark: 1 package built:

- nats-server

---

Error logs: `aarch64-darwin`

python312Packages.nats-py
<pre>FAILED tests/test_js.py::ObjectStoreTest::test_object_big_files - TimeoutError
FAILED tests/test_js.py::ObjectStoreTest::test_object_list - TimeoutError
FAILED tests/test_js.py::ObjectStoreTest::test_object_multi_files - TimeoutError
FAILED tests/test_js.py::ObjectStoreTest::test_object_watch - TimeoutError
FAILED tests/test_js.py::ConsumerReplicasTest::test_number_of_consumer_replicas - TimeoutError
FAILED tests/test_js.py::AccountLimitsTest::test_account_limits - TimeoutError
FAILED tests/test_js.py::V210FeaturesTest::test_fetch_pull_subscribe_bind - TimeoutError
FAILED tests/test_js.py::V210FeaturesTest::test_stream_compression - TimeoutError
FAILED tests/test_js.py::V210FeaturesTest::test_stream_consumer_metadata - TimeoutError
FAILED tests/test_js.py::V210FeaturesTest::test_subject_transforms - TimeoutError
FAILED tests/test_js.py::BadStreamNamesTest::test_add_stream_invalid_names - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_add_service - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_custom_queue_group - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_custom_queue_group_multiple_responses - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_groups - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_monitoring_handlers - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_request_respond - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_service_basics - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_service_stats - TimeoutError
==== 144 failed, 30 passed, 17 skipped, 20 deselected in 4352.57s (1:12:32) ====</pre>

python313Packages.nats-py
<pre>FAILED tests/test_js.py::ObjectStoreTest::test_object_big_files - TimeoutError
FAILED tests/test_js.py::ObjectStoreTest::test_object_list - TimeoutError
FAILED tests/test_js.py::ObjectStoreTest::test_object_multi_files - TimeoutError
FAILED tests/test_js.py::ObjectStoreTest::test_object_watch - TimeoutError
FAILED tests/test_js.py::ConsumerReplicasTest::test_number_of_consumer_replicas - TimeoutError
FAILED tests/test_js.py::AccountLimitsTest::test_account_limits - TimeoutError
FAILED tests/test_js.py::V210FeaturesTest::test_fetch_pull_subscribe_bind - TimeoutError
FAILED tests/test_js.py::V210FeaturesTest::test_stream_compression - TimeoutError
FAILED tests/test_js.py::V210FeaturesTest::test_stream_consumer_metadata - TimeoutError
FAILED tests/test_js.py::V210FeaturesTest::test_subject_transforms - TimeoutError
FAILED tests/test_js.py::BadStreamNamesTest::test_add_stream_invalid_names - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_add_service - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_custom_queue_group - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_custom_queue_group_multiple_responses - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_groups - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_monitoring_handlers - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_request_respond - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_service_basics - TimeoutError
FAILED tests/test_micro_service.py::MicroServiceTest::test_service_stats - TimeoutError
==== 144 failed, 30 passed, 17 skipped, 20 deselected in 4349.00s (1:12:28) ====</pre>
