From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: 1.14.4.3 -> 1.14.5
Date: Mon, 07 Oct 2024 11:02:47 +0000
Message-ID: <345946.c2396605106@nixpkgs.nixlore.dev>
In-Reply-To: <345946@nixpkgs.nixlore.dev>
References: <345946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345946#issuecomment-2396605106
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 this the tail for paperless-ngx against master:

```
      > FAILED src/documents/tests/test_management_consumer.py::TestConsumer::test_consume_file - AssertionError: Expected 'delay' to have been called once. Called 0 times.
       > FAILED src/documents/tests/test_management_consumer.py::TestConsumer::test_mac_write - AssertionError: 2 != 0
       > FAILED src/documents/tests/test_management_consumer.py::TestConsumer::test_slow_write_and_move - AssertionError: Expected 'delay' to have been called once. Called 0 times.
       > FAILED src/documents/tests/test_management_consumer.py::TestConsumer::test_slow_write_incomplete - AssertionError: Expected 'delay' to have been called once. Called 0 times.
       > FAILED src/documents/tests/test_management_consumer.py::TestConsumer::test_slow_write_pdf - AssertionError: Expected 'delay' to have been called once. Called 0 times.
       > FAILED src/documents/tests/test_management_consumer.py::TestConsumerRecursive::test_consume_file - AssertionError: Expected 'delay' to have been called once. Called 0 times.
       > FAILED src/documents/tests/test_management_consumer.py::TestConsumerRecursive::test_mac_write - AssertionError: 2 != 0
       > FAILED src/documents/tests/test_management_consumer.py::TestConsumerRecursive::test_slow_write_and_move - AssertionError: Expected 'delay' to have been called once. Called 0 times.
       > FAILED src/documents/tests/test_management_consumer.py::TestConsumerRecursive::test_slow_write_incomplete - AssertionError: Expected 'delay' to have been called once. Called 0 times.
       > FAILED src/documents/tests/test_management_consumer.py::TestConsumerRecursive::test_slow_write_pdf - AssertionError: Expected 'delay' to have been called once. Called 0 times.
       > FAILED src/documents/tests/test_management_consumer.py::TestConsumerTags::test_consume_file_with_path_tags - AssertionError: Expected 'delay' to have been called once. Called 0 times.
       > 11 failed, 1030 passed, 14 skipped, 5 deselected, 95 warnings in 618.42s (0:10:18)
```

Since paperless-ngx is fine on current master without the HDF5 update, I assume that this may be caused by the update (although it is not obvious). However, I leave the fixing of dependent packages to the respective maintainers.
