From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlto: use strictDeps
Date: Fri, 06 Dec 2024 16:19:06 +0000
Message-ID: <353329.rc1873649002@nixpkgs.nixlore.dev>
In-Reply-To: <353329.patch.06715a236845@nixpkgs.nixlore.dev>
References: <353329@nixpkgs.nixlore.dev> <353329.patch.06715a236845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353329#discussion_r1873649002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/xmlto/default.nix b/pkgs/tools/typesetting/xmlto/default.nix
> @@ -48,18 +48,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    nativeBuildInputs = [
>      autoreconfHook
>      makeWrapper
> -    flex
>      getopt
> -  ];
> -
> -  buildInputs = [

Did you verify that XSLTPROC_PATH is still set in result/bin/.xmlto-wrapped?
