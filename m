From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remote-desktop-manager: init at 2023.3.1.4
Date: Thu, 29 Feb 2024 00:10:59 +0000
Message-ID: <277724.rc1506824970@nixpkgs.nixlore.dev>
In-Reply-To: <277724.patch.f3fd8204d598@nixpkgs.nixlore.dev>
References: <277724@nixpkgs.nixlore.dev> <277724.patch.f3fd8204d598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277724#discussion_r1506824970
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/remote-desktop-manager/default.nix b/pkgs/applications/networking/remote/remote-desktop-manager/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +,
> +}:
> +let
> +  pname = "remote-desktop-manager";
> +  version = "2023.3.1.4";
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "remote-desktop-manager";
  version = "2023.3.1.4";
```
