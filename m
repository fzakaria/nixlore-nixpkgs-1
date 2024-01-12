From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmd, nmt: init at 0.5.0
Date: Fri, 12 Jan 2024 10:51:35 +0000
Message-ID: <280467.rc1450235585@nixpkgs.nixlore.dev>
In-Reply-To: <280467.rc1450184870@nixpkgs.nixlore.dev>
References: <280467@nixpkgs.nixlore.dev> <280467.rc1450184870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280467#discussion_r1450235585
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-lib-nmt/package.nix b/pkgs/by-name/ni/nix-lib-nmt/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mkdir -pv "$out"
> +    cp -rv * "$out"
> +  '';
> +
> +  meta = {
> +    homepage = "https://git.sr.ht/~rycee/nmt";
> +    description =
> +      "A basic test framework for projects using the Nixpkgs module system";

Nixpkgs is a proper noun and seems to be referred to with a capital N in many places. See, e.g., the repo README.md file.
