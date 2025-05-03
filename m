From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] edopro: 40.1.4 -> 41.0.2
Date: Sat, 03 May 2025 17:36:18 +0000
Message-ID: <403242.r2813274909@nixpkgs.nixlore.dev>
In-Reply-To: <403242@nixpkgs.nixlore.dev>
References: <403242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403242#pullrequestreview-2813274909
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403242`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- edopro

---

LGTM. Check failure is due to some treewide changes from master that haven't been backported to stable. Changes look not necessary to me, so going ahead with this as-is.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
