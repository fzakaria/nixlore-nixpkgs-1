From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] podlet: init at version 0.3.0
Date: Fri, 11 Oct 2024 12:35:36 +0000
Message-ID: <347782.rc1796894761@nixpkgs.nixlore.dev>
In-Reply-To: <347782.patch.6f73b71e1a33@nixpkgs.nixlore.dev>
References: <347782@nixpkgs.nixlore.dev> <347782.patch.6f73b71e1a33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347782#discussion_r1796894761
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podlet/package.nix b/pkgs/by-name/po/podlet/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  cargoHash = "sha256-0V2DTpEjDgo+NQHw1d01g24zi6u1PxS4jB8LPfC6MP0=";
> +
> +  meta = {
> +    description =
> +      "Podlet generates Podman Quadlet files from a Podman command, compose file, or existing object.";
> +    homepage = "https://github.com/containers/podlet";
> +    license = lib.licenses.mpl20;
> +    maintainers = [ ];

Could you add yourself to the maintainer list?
