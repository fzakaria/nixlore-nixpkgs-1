From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: manage first-time contribution labels
Date: Sat, 21 Jun 2025 22:18:37 +0000
Message-ID: <417916.rc2160168501@nixpkgs.nixlore.dev>
In-Reply-To: <417916.patch.5b5b18c875ca@nixpkgs.nixlore.dev>
References: <417916@nixpkgs.nixlore.dev> <417916.patch.5b5b18c875ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417916#discussion_r2160168501
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix

L34-L37 should be updated to show an attrset for the `labels` attribute: https://github.com/NixOS/nixpkgs/blob/bc977c96159dbdcae3c2f370ece3a946c60df5f8/ci/eval/compare/default.nix#L34-L37
