From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nanomq:_0.20.8_=E2=86=92_0.22.1?=
Date: Sat, 24 Aug 2024 12:22:22 +0000
Message-ID: <325328.rc1729951555@nixpkgs.nixlore.dev>
In-Reply-To: <325328.rc1728013543@nixpkgs.nixlore.dev>
References: <325328@nixpkgs.nixlore.dev> <325328.rc1728013543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325328#discussion_r1729951555
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanomq/package.nix b/pkgs/by-name/na/nanomq/package.nix
> @@ -62,24 +62,24 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    # disabled by default - not 100% reliable and making nanomq depend on
>    # mosquitto would annoy people
>    doInstallCheck = false;
>    nativeInstallCheckInputs = [
>      mosquitto
>      netcat-gnu
> -    (python3.withPackages (ps: with ps; [ jinja2 requests paho-mqtt ]))

I guess it will at least stop people going down the avenue of thinking "oh I just need to give it paho..."

(not sure I meant to commit this come to think...)
