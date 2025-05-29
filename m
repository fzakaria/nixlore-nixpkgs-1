From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidenv: fix autoupdate and custom XMLs
Date: Thu, 29 May 2025 12:57:51 +0000
Message-ID: <411999.rc2113891141@nixpkgs.nixlore.dev>
In-Reply-To: <411999.rc2113434764@nixpkgs.nixlore.dev>
References: <411999@nixpkgs.nixlore.dev> <411999.rc2113434764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411999#discussion_r2113891141
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/test-suite.nix b/pkgs/development/mobile/androidenv/test-suite.nix
> @@ -18,6 +18,7 @@ let
>  in
>  stdenv.mkDerivation {
>    name = "androidenv-test-suite";
> +  version = "1";

so this is kind of a shell package, which is used to update android env, that also has passthru.tests?
