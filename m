From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: 0.7.0 -> 0.7.1
Date: Fri, 08 Nov 2024 10:44:41 +0000
Message-ID: <354419.r2423358800@nixpkgs.nixlore.dev>
In-Reply-To: <354419@nixpkgs.nixlore.dev>
References: <354419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354419#pullrequestreview-2423358800
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM except:

Regarding the hash change for `tuic-1.3.1`, see https://github.com/Watfaq/clash-rs/pull/635#pullrequestreview-2423325700

A changing source hash without version update seems suspicious and we should always check why that happens.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 354419`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clash-rs
