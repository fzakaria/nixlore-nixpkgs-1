From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py3exiv2: fix build on Darwin
Date: Fri, 18 Apr 2025 12:20:26 +0000
Message-ID: <399005.c2815342549@nixpkgs.nixlore.dev>
In-Reply-To: <399005@nixpkgs.nixlore.dev>
References: <399005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399005#issuecomment-2815342549
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 399005`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- mediagoblin
- mediagoblin.dist

  :white_check_mark: 6 packages built:

- python312Packages.py3exiv2
- python312Packages.py3exiv2.dist
- python313Packages.py3exiv2
- python313Packages.py3exiv2.dist
- vimiv-qt
- vimiv-qt.dist

----

Update: maybe not related, `mediagoblin` was broken by `gst-python`
