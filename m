From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llhttp: 9.2.0 -> 9.2.1
Date: Sat, 06 Apr 2024 07:03:22 +0000
Message-ID: <301518.rc1554538858@nixpkgs.nixlore.dev>
In-Reply-To: <301518.patch.283865c4b34d@nixpkgs.nixlore.dev>
References: <301518@nixpkgs.nixlore.dev> <301518.patch.283865c4b34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301518#discussion_r1554538858
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/llhttp/default.nix b/pkgs/development/libraries/llhttp/default.nix
> @@ -21,16 +21,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
>    meta = with lib; {
>      description = "Port of http_parser to llparse";
>      homepage = "https://llhttp.org/";
>      changelog = "https://github.com/nodejs/llhttp/releases/tag/release/v${finalAttrs.version}";
>      license = licenses.mit;
> -    pkgConfigModules = [ "libllhttp" ];

I'm unfamiliar with this meta attribute. Is there consensus on removing it?
