From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] opentabletdriver: 0.6.4.0 -> 0.6.4.0-unstable-2024-11-25
Date: Sat, 30 Nov 2024 14:06:14 +0000
Message-ID: <360389.r2470908969@nixpkgs.nixlore.dev>
In-Reply-To: <360389@nixpkgs.nixlore.dev>
References: <360389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360389#pullrequestreview-2470908969
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the many fixes and cleanups!

Tested it on x86_64-linux with the NixOS module and it works well, changes mostly LGTM.

Some nits, feel free to ignore if you think it's not important:
- the desktop item shoudn't depend on `meta` attributes
- remove `with lib;` from `meta`

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 360389`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- opentabletdriver
