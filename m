From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 1.14.8 -> 1.15.4
Date: Mon, 25 Dec 2023 01:25:12 +0000
Message-ID: <276584.rc1435904830@nixpkgs.nixlore.dev>
In-Reply-To: <276584.patch.4dca06e70817@nixpkgs.nixlore.dev>
References: <276584@nixpkgs.nixlore.dev> <276584.patch.4dca06e70817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276584#discussion_r1435904830
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vault/default.nix b/pkgs/tools/security/vault/default.nix
> @@ -46,7 +46,7 @@ buildGoModule rec {
>      homepage = "https://www.vaultproject.io/";
>      description = "A tool for managing secrets";
>      changelog = "https://github.com/hashicorp/vault/blob/v${version}/CHANGELOG.md";
> -    license = licenses.mpl20;
> +    license = licenses.bsl11;

https://github.com/hashicorp/vault/commit/0b12cdcfd17278d7cca25ec37ffacd96b8d5c6c7
