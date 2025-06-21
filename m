From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: manage first-time contribution labels
Date: Sat, 21 Jun 2025 22:22:50 +0000
Message-ID: <417916.rc2160169463@nixpkgs.nixlore.dev>
In-Reply-To: <417916.patch.5b5b18c875ca@nixpkgs.nixlore.dev>
References: <417916@nixpkgs.nixlore.dev> <417916.patch.5b5b18c875ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417916#discussion_r2160169463
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -99,17 +99,18 @@ let
>          labels =
>            (getLabels rebuildCountByKernel)

The parentheses here were never needed. Now would be a good time to remove them, if you wanted. :grin:
