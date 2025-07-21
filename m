From: "ananthb" <ananthb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.miraie-ac: init at 1.1.1
Date: Mon, 21 Jul 2025 07:43:33 +0000
Message-ID: <422479.rc2218429856@nixpkgs.nixlore.dev>
In-Reply-To: <422479.rc2217873581@nixpkgs.nixlore.dev>
References: <422479@nixpkgs.nixlore.dev> <422479.rc2217873581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422479#discussion_r2218429856
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/miraie/package.nix b/pkgs/servers/home-assistant/custom-components/miraie/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  domain = "miraie";
> +  version = "1.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "rkzofficial";
> +    repo = "ha-miraie-ac";
> +    tag = version;
> +    #hash = "sha256-gi5xlBOY6ek5roQKNqL7I0jrmJNPrxHHwEqOB/n2Itk=";

I put a lib.fakeHash in. Does that work?
