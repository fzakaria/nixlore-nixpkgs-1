From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: 7.4.3 -> 7.5.3 and use non-EOL dotnet
Date: Thu, 13 Feb 2025 20:25:56 +0000
Message-ID: <378332.rc1955168885@nixpkgs.nixlore.dev>
In-Reply-To: <378332.rc1955153531@nixpkgs.nixlore.dev>
References: <378332@nixpkgs.nixlore.dev> <378332.rc1955153531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378332#discussion_r1955168885
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix
> @@ -1,23 +1,24 @@
> [...]
> +  version = "7.5.3";
>  
>    src = fetchFromGitHub {
>      owner = "cyanfish";
>      repo = "naps2";
> -    rev = "v${version}";
> +    tag = "v${version}";
>      hash = "sha256-/qSfxGHcCSoNp516LFYWgEL4csf8EKgtSffBt1C02uE=";

Oops, accidentally did that thing from #310373
> It will be a silent incorrect behavior when the FOD is cached locally (reusing the old one)
