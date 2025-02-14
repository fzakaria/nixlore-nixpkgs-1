From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] containeryard: init at 0.3.12
Date: Fri, 14 Feb 2025 23:05:31 +0000
Message-ID: <371544.rc1956825714@nixpkgs.nixlore.dev>
In-Reply-To: <371544.patch.f9e63804f2a5@nixpkgs.nixlore.dev>
References: <371544@nixpkgs.nixlore.dev> <371544.patch.f9e63804f2a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371544#discussion_r1956825714
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/containeryard/package.nix b/pkgs/by-name/co/containeryard/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  meta = with lib; {
> +    description = "ContainerYard is a declarative, reproducible, and reusable decentralized approach for defining containers. Think Nix flakes meets Containerfiles (aka Dockerfiles).";

This description is too long, and does not satisfies the guidelines: https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
