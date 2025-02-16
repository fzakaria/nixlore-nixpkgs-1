From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, thunderbird: enable wrapped derivations for darwin
Date: Sun, 16 Feb 2025 20:16:17 +0000
Message-ID: <377863.rc1957405178@nixpkgs.nixlore.dev>
In-Reply-To: <377863.patch.b856437376fd@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev> <377863.patch.b856437376fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863#discussion_r1957405178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
> @@ -98,6 +99,7 @@ stdenv.mkDerivation {
>  
>    passthru = {
>      inherit binaryName;
> +    inherit applicationName;

```suggestion
    inherit binaryName applicationName;
```
