From: "sandptel" <sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trawl: init at 0.2.5
Date: Mon, 26 May 2025 06:21:32 +0000
Message-ID: <388656.rc2106631964@nixpkgs.nixlore.dev>
In-Reply-To: <388656.rc2083290577@nixpkgs.nixlore.dev>
References: <388656@nixpkgs.nixlore.dev> <388656.rc2083290577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388656#discussion_r2106631964
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trawl/package.nix b/pkgs/by-name/tr/trawl/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "trawl";
> +  version = "0.2.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "sandptel";

for now I have set `doCheck = false;`
