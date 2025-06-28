From: "Sylonin" <Sylonin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tldx: init at 1.2.6
Date: Sat, 28 Jun 2025 03:57:15 +0000
Message-ID: <412998.rc2173111256@nixpkgs.nixlore.dev>
In-Reply-To: <412998.rc2166909384@nixpkgs.nixlore.dev>
References: <412998@nixpkgs.nixlore.dev> <412998.rc2166909384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412998#discussion_r2173111256
X-GitHub-Login: Sylonin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tldx/package.nix b/pkgs/by-name/tl/tldx/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-+I1fFsHnOMK8oW810fj2cmD3jdunSFL/btaxLZCXcts=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=v${finalAttrs.version}"

Done!
