From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] ytdl-sub: enable tests
Date: Sun, 22 Jun 2025 13:39:08 +0000
Message-ID: <418989.c2994221207@nixpkgs.nixlore.dev>
In-Reply-To: <418989@nixpkgs.nixlore.dev>
References: <418989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418989#issuecomment-2994221207
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418989`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/15807069876

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-linux` (sandbox = true)

  :x: 2 packages failed to build:

- ytdl-sub
- ytdl-sub.dist

---

Error logs: `aarch64-linux`

ytdl-sub
<pre>tests/integration/plugins/test_file_convert.py: 16 warnings
tests/integration/plugins/test_filter.py: 16 warnings
tests/integration/plugins/test_music_tags.py: 2 warnings
tests/integration/plugins/test_nfo_tags.py: 16 warnings
tests/integration/plugins/test_output_options.py: 34 warnings
tests/integration/plugins/test_throttle_protection.py: 56 warnings
tests/integration/plugins/test_thumbnail_plugins.py: 32 warnings
tests/integration/prebuilt_presets/test_filter_keywords.py: 96 warnings
tests/integration/prebuilt_presets/test_tv_show_by_date.py: 236 warnings
tests/integration/prebuilt_presets/test_tv_show_collection.py: 482 warnings
tests/unit/entries/test_entry.py: 10 warnings
tests/unit/script/functions/test_date_functions.py: 2 warnings
  /nix/store/6a0jnl42gxnvbcsg218p5dg808w9959v-ytdl-sub-2025.06.19.post1/lib/python3.12/site-packages/ytdl_sub/script/functions/date_functions.py:14: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    return String(datetime.utcfromtimestamp(posix_timestamp.value).strftime(date_format.value))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/integration/plugins/test_thumbnail_plugins.py::TestThumbnailPlugins::test_thumbnail[True-False] - AssertionError: MD5 hash for JMC/Mock Entry 20-1.jpg does not match: e242a8...
FAILED tests/integration/plugins/test_thumbnail_plugins.py::TestThumbnailPlugins::test_thumbnail[False-False] - AssertionError: MD5 hash for JMC/Mock Entry 20-1.jpg does not match: e242a8...
=== 2 failed, 932 passed, 19 deselected, 1048 warnings in 291.46s (0:04:51) ====</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- ytdl-sub
- ytdl-sub.dist

---

Error logs: `aarch64-darwin`

ytdl-sub
<pre>tests/integration/plugins/test_file_convert.py: 16 warnings
tests/integration/plugins/test_filter.py: 16 warnings
tests/integration/plugins/test_music_tags.py: 2 warnings
tests/integration/plugins/test_nfo_tags.py: 16 warnings
tests/integration/plugins/test_output_options.py: 34 warnings
tests/integration/plugins/test_throttle_protection.py: 56 warnings
tests/integration/plugins/test_thumbnail_plugins.py: 32 warnings
tests/integration/prebuilt_presets/test_filter_keywords.py: 96 warnings
tests/integration/prebuilt_presets/test_tv_show_by_date.py: 236 warnings
tests/integration/prebuilt_presets/test_tv_show_collection.py: 482 warnings
tests/unit/entries/test_entry.py: 10 warnings
tests/unit/script/functions/test_date_functions.py: 2 warnings
  /nix/store/9xbzh1lcrn2s5g4pc89407arli6darq3-ytdl-sub-2025.06.19.post1/lib/python3.12/site-packages/ytdl_sub/script/functions/date_functions.py:14: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    return String(datetime.utcfromtimestamp(posix_timestamp.value).strftime(date_format.value))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/integration/plugins/test_thumbnail_plugins.py::TestThumbnailPlugins::test_thumbnail[True-False] - AssertionError: MD5 hash for JMC/Mock Entry 20-1.jpg does not match: e242a8...
FAILED tests/integration/plugins/test_thumbnail_plugins.py::TestThumbnailPlugins::test_thumbnail[False-False] - AssertionError: MD5 hash for JMC/Mock Entry 20-1.jpg does not match: e242a8...
=== 2 failed, 932 passed, 19 deselected, 1048 warnings in 309.08s (0:05:09) ====</pre>
