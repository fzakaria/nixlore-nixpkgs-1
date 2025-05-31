From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updog: modernize
Date: Sat, 31 May 2025 01:09:22 +0000
Message-ID: <412491.rc2116960482@nixpkgs.nixlore.dev>
In-Reply-To: <412491.rc2116950816@nixpkgs.nixlore.dev>
References: <412491@nixpkgs.nixlore.dev> <412491.rc2116950816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412491#discussion_r2116960482
X-GitHub-Login: ethancedwards8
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

ahhhh. Darn. Thanks lol.
