From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update k3s packages and init v1.31.0
Date: Tue, 03 Sep 2024 20:17:25 +0000
Message-ID: <339264.r2278408535@nixpkgs.nixlore.dev>
In-Reply-To: <339264@nixpkgs.nixlore.dev>
References: <339264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339264#pullrequestreview-2278408535
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This PR LGTM.

In my opinion, because we released 24.05 with 1.28 and 1.29, we should backport the updates to 24.05 in addition to 1.30 and 1.31. For 24.11, we just need to be sure that the next NixOS release only goes out with the latest (which I think should be 1.31 for a November release).

Result of `nixpkgs-review pr 339264` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- k3s (k3s_1_30)
- k3s_1_28
- k3s_1_29
- k3s_1_31

Reviewed-by: wrmilling <wrmilling@users.noreply.github.com>
