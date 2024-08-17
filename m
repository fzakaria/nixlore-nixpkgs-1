From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Bump jetbrains 2024.2
Date: Sat, 17 Aug 2024 15:09:00 +0000
Message-ID: <334777.rc1720789908@nixpkgs.nixlore.dev>
In-Reply-To: <334777.rc1720770175@nixpkgs.nixlore.dev>
References: <334777@nixpkgs.nixlore.dev> <334777.rc1720770175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334777#discussion_r1720789908
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/bin/linux.nix b/pkgs/applications/editors/jetbrains/bin/linux.nix
> @@ -116,7 +116,7 @@ with stdenv; lib.makeOverridable mkDerivation (rec {
>        --set-default LOCALE_ARCHIVE "${glibcLocales}/lib/locale/locale-archive" \
>        --set-default ${hiName}_VM_OPTIONS ${vmoptsFile}
>  
> -    ln -s "$out/$pname/bin/${loName}.sh" $out/bin/$pname
> +    ln -s "$out/$pname/bin/${loName}" $out/bin/$pname

Ah. Thanks for catching and fixing!
