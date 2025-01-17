From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dirsearch: enable tests & misc fixes
Date: Fri, 17 Jan 2025 00:34:43 +0000
Message-ID: <365128.c2597188258@nixpkgs.nixlore.dev>
In-Reply-To: <365128@nixpkgs.nixlore.dev>
References: <365128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365128#issuecomment-2597188258
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 365128`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python311Packages.dirsearch
- python311Packages.dirsearch.dist
- python312Packages.dirsearch
- python312Packages.dirsearch.dist

pytest output:
```
dirsearch> ============================= test session starts ==============================
dirsearch> platform linux -- Python 3.11.11, pytest-8.3.3, pluggy-1.5.0
dirsearch> rootdir: /build/source
dirsearch> collected 18 items / 1 deselected / 17 selected
dirsearch>
dirsearch> tests/connection/test_dns.py .                                           [  5%]
dirsearch> tests/parse/test_headers.py ..                                           [ 17%]
dirsearch> tests/parse/test_url.py ..                                               [ 29%]
dirsearch> tests/utils/test_common.py ...                                           [ 47%]
dirsearch> tests/utils/test_crawl.py ...                                            [ 64%]
dirsearch> tests/utils/test_diff.py ..                                              [ 76%]
dirsearch> tests/utils/test_mimetype.py ...                                         [ 94%]
dirsearch> tests/utils/test_random.py .                                             [100%]
dirsearch>
dirsearch> ======================= 17 passed, 1 deselected in 0.13s =======================```
