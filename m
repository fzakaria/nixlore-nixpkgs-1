From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hot-resize: init at 0.1.1
Date: Fri, 28 Feb 2025 19:41:49 +0000
Message-ID: <385815.rc1975929935@nixpkgs.nixlore.dev>
In-Reply-To: <385815.rc1975895194@nixpkgs.nixlore.dev>
References: <385815@nixpkgs.nixlore.dev> <385815.rc1975895194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385815#discussion_r1975929935
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hot-resize/package.nix b/pkgs/by-name/ho/hot-resize/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "hot-resize";
> +  version = "v0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "liberodark";
> +    repo = "hot-resize";
> +    tag = "${finalAttrs.version}";

I didn't catch that :/
