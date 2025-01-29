From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.b2sdk: 2.7.0 -> 2.8.1, backblaze-b2: 4.3.1 -> 4.3.2
Date: Wed, 29 Jan 2025 08:52:54 +0000
Message-ID: <376487.r2580368894@nixpkgs.nixlore.dev>
In-Reply-To: <376487@nixpkgs.nixlore.dev>
References: <376487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376487#pullrequestreview-2580368894
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`backblaze-b2` fails due to different download URLs (https://paste.fliegendewurst.eu/gvmaed.log)
```
=========================== short test summary info ============================
FAILED test/unit/console_tool/test_get_url.py::test_get_url - AssertionError: 'http://download.example.com/b2api/v2/b2_download_file_by_i...
FAILED test/unit/console_tool/test_get_url.py::test_get_url__b2id_uri - AssertionError: 'http://download.example.com/b2api/v2/b2_download_file_by_i...
FAILED test/unit/console_tool/test_get_url.py::test_make_url - AssertionError: 'http://download.example.com/b2api/v2/b2_download_file_by_i...
============ 3 failed, 143 passed, 9 skipped, 32 warnings in 6.76s =============
```
Should be an easy fix
