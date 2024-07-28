From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Intel VTune
Date: Sun, 28 Jul 2024 23:34:17 +0000
Message-ID: <307132.rc1694359491@nixpkgs.nixlore.dev>
In-Reply-To: <307132@nixpkgs.nixlore.dev>
References: <307132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307132#discussion_r1694359491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vtune-sepdk/default.nix b/pkgs/os-specific/linux/vtune-sepdk/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    coreutils
> +    gnugrep
> +    gnused
> +    kmod
> +    procps
> +    python3
> +    shadow
> +    su

that is useless here as it does not have the setuid bit in the nix store. We nee to rely on the wrapper.
