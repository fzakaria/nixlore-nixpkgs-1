From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tenacity: 9.1.2 -> 9.1.4
Date: Tue, 02 Sep 2025 11:30:16 +0000
Message-ID: <403127.c3244933043@nixpkgs.nixlore.dev>
In-Reply-To: <403127@nixpkgs.nixlore.dev>
References: <403127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403127#issuecomment-3244933043
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pretix:
```python
= 1 failed, 5553 passed, 18 skipped, 1 xfailed, 154 warnings, 3 rerun in 48.38s =
FAILED src/tests/api/test_orders.py::test_orderposition_detail - AssertionError: assert {'addon_to': ... 'Peter', ...} == {'id': 1, 'or...gi...
E         Differing items:
E         {'print_logs': [{'datetime': '2017-12-01T12:00:00Z', 'device_id': -1, 'id': 1, 'info': {'cashier': 1234}, ...}]} != {'print_logs': [{'datetime': '2017-12-01T12:00:00Z', 'device_id': 1, 'id': 1, 'info': {'cashier': 1234}, ...}]}
```

swh-journal:
```python
============= 1 failed, 60 passed, 1 warning in 228.38s (0:03:48) ==============
FAILED swh/journal/tests/test_kafka_writer.py::test_kafka_writer_delete - AssertionError: assert {'author': {'email': b'', 'fullname': b'foo', 'name': b'foo'}, 'date': {'offset_bytes': b'+0200', 'timestamp': {'micro...': 1234567890}}, 'id': b'\x80Y\xdcN\x17\xfc\xd0\xe5\x1c\xa3\xbc\xd6\xb8\x0fEw\xd2\x81\xfd\x08', 'message': b'foo', ...} is None
```

All other x86_64-linux issues are already failing on hydra or depend on failed things
