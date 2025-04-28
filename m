From: "hugolgst" <hugolgst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Mon, 28 Apr 2025 07:26:43 +0000
Message-ID: <402086.rc2063046397@nixpkgs.nixlore.dev>
In-Reply-To: <402086.rc2062882079@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev> <402086.rc2062882079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#discussion_r2063046397
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  kotlin,
> +  nix-update-script,
> +}:
> +let
> +  jdk = temurin-bin-21;
> +  gradleOverlay = gradle.override { java = jdk; };
> +  kotlinOverlay = kotlin.override { jre = jdk; };
> +  commitHash = "8bd738e";

that's a good point will think about it although it would have been nicer if you said this in the first message, as it was not clear at all what you were talking about.
