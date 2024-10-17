From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glycin-loaders: 1.0.1 -> 1.1.1
Date: Thu, 17 Oct 2024 22:40:33 +0000
Message-ID: <349368.rc1805531601@nixpkgs.nixlore.dev>
In-Reply-To: <349368.rc1805496548@nixpkgs.nixlore.dev>
References: <349368@nixpkgs.nixlore.dev> <349368.rc1805496548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349368#discussion_r1805531601
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
> @@ -47,14 +50,23 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    buildInputs = [
> +    gobject-introspection

part of the new meson.build but just noticed it is only for testing.

```
if get_option('tests')
  dependency('gio-2.0', version: gio_req)
```

https://gitlab.gnome.org/sophie-h/glycin/-/compare/1.0.1...1.1.1?page=4#e7efb14c7d4883f4146c2a32ae45f984ca9c1ce3
