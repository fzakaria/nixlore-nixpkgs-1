From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 13:03:59 +0000
Message-ID: <402019.rc2197679402@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.61bb2e6c709f@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.61bb2e6c709f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197679402
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/samples.nix b/pkgs/by-name/de/depthai-core/samples.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "samples";
> +  version = "unstable-2025-01-23";
> +
> +  src = fetchFromGitHub {
> +    owner = "oliora";
> +    repo = "samples";
> +    rev = "58dead450bdac418fc55dfc512b8411556f51c0e";
> +    sha256 = "sha256-9rLG4Kg+YrGUCeIUys52oNQ+eTTycHtO81u9SQiOxEE=";

Should use `hash`, not `sha256`.
