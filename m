From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: build from source
Date: Wed, 17 Jul 2024 06:35:15 +0000
Message-ID: <327592.rc1680492638@nixpkgs.nixlore.dev>
In-Reply-To: <327592.rc1679961918@nixpkgs.nixlore.dev>
References: <327592@nixpkgs.nixlore.dev> <327592.rc1679961918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327592#discussion_r1680492638
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -20,25 +19,38 @@
> [...]
> -  dontUnpack = true;
> +  doCheck = true;
>  
> -  nativeBuildInputs = [
> -    copyDesktopItems
> -    makeWrapper
> +  gradleFlags = [
> +    "build"

Ah, I don't need the build flag? Sorry, I misread the previous review as just adding `doCheck`.
