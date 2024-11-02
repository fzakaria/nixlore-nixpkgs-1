From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry-kwallet: init at 3.03, kwalletcli: autoformat
Date: Sat, 02 Nov 2024 12:55:28 +0000
Message-ID: <344299.rc1826564798@nixpkgs.nixlore.dev>
In-Reply-To: <344299.patch.ec1df1448a4e@nixpkgs.nixlore.dev>
References: <344299@nixpkgs.nixlore.dev> <344299.patch.ec1df1448a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344299#discussion_r1826564798
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinentry-kwallet/package.nix b/pkgs/by-name/pi/pinentry-kwallet/package.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, kwalletcli }:
> +stdenv.mkDerivation {
> +  pname = "pinentry-kwallet";
> +  version = kwalletcli.version;
> +
> +  phases = [ "buildPhase" ];

```suggestion
```
See #28910. You can add `dontBuild = true` etc.
