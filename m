From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-warp: include desktop-file-util to allow browser to open
Date: Fri, 14 Feb 2025 11:03:00 +0000
Message-ID: <381023.r2617456766@nixpkgs.nixlore.dev>
In-Reply-To: <381023@nixpkgs.nixlore.dev>
References: <381023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381023#pullrequestreview-2617456766
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 381023`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cloudflare-warp

---

Their package for ubuntu looks like requiring the desktop-file-utils 👍

https://github.com/NixOS/nixpkgs/pull/358952#issue-2690238336
```
The following additional packages will be installed:
  desktop-file-utils gnupg2 libnss3-tools
Suggested packages:
  traceroute
```

Reviewed-by: kachick <kachick@users.noreply.github.com>
