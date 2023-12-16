From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrtool: 0.8.5 -> 0.10.0
Date: Sat, 16 Dec 2023 20:36:48 +0000
Message-ID: <274806.rc1428909197@nixpkgs.nixlore.dev>
In-Reply-To: <274806.patch.b94c806d9380@nixpkgs.nixlore.dev>
References: <274806@nixpkgs.nixlore.dev> <274806.patch.b94c806d9380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274806#discussion_r1428909197
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qr/qrtool/package.nix b/pkgs/by-name/qr/qrtool/package.nix
> @@ -6,18 +6,18 @@
> [...]
> +  version = "0.9.0";
>  
>    src = fetchFromGitHub {
>      owner = "sorairolake";
>      repo = "qrtool";
> -    rev = "v${version}";
> -    sha256 = "sha256-jrvNZGO1VIDo6Mz3NKda1C7qZUtF9T00CAFK8yoGWjc=";
> +    rev = "v0.9.0";

I'm not sure why you made this change but it seems fine
