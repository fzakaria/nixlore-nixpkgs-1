From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dependency-track: init at 4.11.6
Date: Fri, 26 Jul 2024 16:45:15 +0000
Message-ID: <328669.rc1693340367@nixpkgs.nixlore.dev>
In-Reply-To: <328669.rc1692990827@nixpkgs.nixlore.dev>
References: <328669@nixpkgs.nixlore.dev> <328669.rc1692990827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328669#discussion_r1693340367
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
> @@ -93,6 +94,7 @@ stdenv.mkDerivation (builtins.removeAttrs args [ "mvnFetchExtraArgs" ] // {
>      runHook preBuild
>  
>      mvnDeps=$(cp -dpR ${fetchedMavenDeps}/.m2 ./ && chmod +w -R .m2 && pwd)
> +    ${afterDepsSetup}

Another thing: GitHub allows comments on commits, but only after they have been committed.
