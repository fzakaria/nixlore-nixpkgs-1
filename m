From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] better-commits: init at 1.16.1
Date: Sun, 06 Apr 2025 00:11:20 +0000
Message-ID: <396449.rc2029998585@nixpkgs.nixlore.dev>
In-Reply-To: <396449.patch.c68bb83cf7d2@nixpkgs.nixlore.dev>
References: <396449@nixpkgs.nixlore.dev> <396449.patch.c68bb83cf7d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396449#discussion_r2029998585
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-commits/package.nix b/pkgs/by-name/be/better-commits/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-g34UutgT5315BpsQSuGGLIU6Ga+hpEz74HNLKKOB+ec=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "A CLI for creating better commits following the conventional commits specification";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
> Not start with the definite or an indefinite article.

Dropping the A and just doing "CLI for creating better commits following the conventional commits specification" should be fine. It's a funky requirement to get used to
