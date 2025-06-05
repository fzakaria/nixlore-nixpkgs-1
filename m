From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpth: init at 3.4.3
Date: Thu, 05 Jun 2025 02:21:43 +0000
Message-ID: <414078.rc2127814769@nixpkgs.nixlore.dev>
In-Reply-To: <414078@nixpkgs.nixlore.dev>
References: <414078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414078#discussion_r2127814769
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-photos-takeout-helper/package.nix b/pkgs/by-name/go/google-photos-takeout-helper/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  dartEntryPoints = {
> +    "bin/gpth" = "bin/gpth.dart";
> +  };
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  meta = {

add `changelog`
