From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updog: modernize
Date: Sat, 31 May 2025 01:05:02 +0000
Message-ID: <412491.rc2116950816@nixpkgs.nixlore.dev>
In-Reply-To: <412491.patch.d9e4dd24f243@nixpkgs.nixlore.dev>
References: <412491@nixpkgs.nixlore.dev> <412491.patch.d9e4dd24f243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412491#discussion_r2116950816
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/updog/package.nix b/pkgs/by-name/up/updog/package.nix
> @@ -1,35 +1,45 @@
> [...]
> +  versionCheckProgramArg = "--version";
> +
> +  # no python tests
>  
> -  meta = with lib; {
> -    description = "Updog is a replacement for Python's SimpleHTTPServer";
> +  meta = {
> +    description = "Rreplacement for Python's SimpleHTTPServer";

typo :)
