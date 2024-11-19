From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] archipelago: build from source
Date: Tue, 19 Nov 2024 17:02:31 +0000
Message-ID: <355563.rc1848735605@nixpkgs.nixlore.dev>
In-Reply-To: <355563.patch.141d58bd9b47@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev> <355563.patch.141d58bd9b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563#discussion_r1848735605
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/enemizer/package.nix b/pkgs/by-name/en/enemizer/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = "Ijwu";
> +    repo = "Enemizer";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-r9QD0vfs5xxR1yWvqDcnPceVrxqR9lN2PxVddWk125w=";
> +  };
> +
> +  patches = [
> +    ./fix-build.patch

Would be nice to have a comment explaining why this is needed
