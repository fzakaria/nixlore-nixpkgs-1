From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: 3.5.19 -> 3.5.21
Date: Wed, 30 Apr 2025 13:31:46 +0000
Message-ID: <403035.r2807068946@nixpkgs.nixlore.dev>
In-Reply-To: <403035@nixpkgs.nixlore.dev>
References: <403035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403035#pullrequestreview-2807068946
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM. Builds. `./results/etcd-x86_64-linux/bin/etcd` seems to work correctly. `nixosTests.etcd` still passes.

I assume you used the script in #403032?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403035`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- etcd (etcd_3_5)

Reviewed-by: dtomvan <dtomvan@users.noreply.github.com>
