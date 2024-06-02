From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asfa: init at 0.10.0
Date: Sun, 02 Jun 2024 22:00:46 +0000
Message-ID: <316730.rc1623659605@nixpkgs.nixlore.dev>
In-Reply-To: <316730.rc1623655908@nixpkgs.nixlore.dev>
References: <316730@nixpkgs.nixlore.dev> <316730.rc1623655908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316730#discussion_r1623659605
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asfa/package.nix b/pkgs/by-name/as/asfa/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +      rev = "v${version}";
> +      hash = "sha256-MnhnwtZmPFhOuiqNiaxJnPu88JOdlpvyVy0YGphblBc=";
> +    };
> +
> +    cargoHash = "sha256-/bRBP/NzcNOXl/nANeOYouUAo3NNbtbV9fxIJrNajYQ=";
> +
> +    buildInputs = [
> +      pkgs.libssh2

Same as above, it was needed to get [crane](https://github.com/ipetkov/crane)-integration working. But I will have to recheck.

After manual verification, it's definitely not needed for this PR… :+1:
