From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Warpgate: init at 0.17.0
Date: Mon, 09 Jun 2025 13:50:28 +0000
Message-ID: <409821.rc2135763947@nixpkgs.nixlore.dev>
In-Reply-To: <409821.patch.16c01fbc4de6@nixpkgs.nixlore.dev>
References: <409821@nixpkgs.nixlore.dev> <409821.patch.16c01fbc4de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409821#discussion_r2135763947
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warpgate/package.nix b/pkgs/by-name/wa/warpgate/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    version = "0.14.1";
> +
> +    env.SOURCE_DATE_EPOCH = 0; # rust-embed determinism
> +
> +    src = fetchFromGitHub {
> +      owner = "warp-tech";
> +      repo = "warpgate";
> +      rev = "v${finalAttrs.version}";

Thanks for reviewing, suggestions committed.
