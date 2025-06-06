From: "Sylonin" <Sylonin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tldx: init at 1.2.6
Date: Fri, 06 Jun 2025 21:58:08 +0000
Message-ID: <412998.rc2132953770@nixpkgs.nixlore.dev>
In-Reply-To: <412998.rc2127523666@nixpkgs.nixlore.dev>
References: <412998@nixpkgs.nixlore.dev> <412998.rc2127523666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412998#discussion_r2132953770
X-GitHub-Login: Sylonin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tldx/package.nix b/pkgs/by-name/tl/tldx/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  vendorHash = "sha256-+I1fFsHnOMK8oW810fj2cmD3jdunSFL/btaxLZCXcts=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=v${finalAttrs.version}"
> +    "-X main.commit=${finalAttrs.src.tag}"

Done
