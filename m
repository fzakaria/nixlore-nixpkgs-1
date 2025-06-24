From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Tue, 24 Jun 2025 18:48:22 +0000
Message-ID: <388939.rc2164683550@nixpkgs.nixlore.dev>
In-Reply-To: <388939.patch.0498f12d0010@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.patch.0498f12d0010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2164683550
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postal.nix b/nixos/tests/postal.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +{
> +  name = "postal";
> +
> +  meta.maintainers = with lib.maintainers; [ MatthieuBarthel ];
> +
> +  # tests are broken on aarch64 on ofborg
> +  meta.broken = pkgs.stdenv.hostPlatform.isAarch64;

I personally don't feel comfortable merging this with tests being marked broken on aarch64.
