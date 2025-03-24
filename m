From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sauce-connect: 4.9.1 -> 5.2.2
Date: Mon, 24 Mar 2025 22:42:40 +0000
Message-ID: <385575.rc2011022215@nixpkgs.nixlore.dev>
In-Reply-To: <385575.patch.407015698a25@nixpkgs.nixlore.dev>
References: <385575@nixpkgs.nixlore.dev> <385575.patch.407015698a25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385575#discussion_r2011022215
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sauce-connect/default.nix b/pkgs/development/tools/sauce-connect/default.nix
> @@ -29,28 +34,45 @@ stdenv.mkDerivation rec {
> [...]
>    dontStrip = true;
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Secure tunneling app for executing tests securely when testing behind firewalls";
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> -    license = licenses.unfree;
> +    license = lib.licenses.unfree;

```suggestion
    license = lib.licenses.mit;
```
?
