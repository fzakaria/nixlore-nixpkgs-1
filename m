From: "pschmitt" <pschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] distrobox: 1.5.0.2 -> 1.6.0.1
Date: Tue, 21 Nov 2023 07:13:00 +0000
Message-ID: <268800.rc1400114495@nixpkgs.nixlore.dev>
In-Reply-To: <268800.patch.3755aefcb911@nixpkgs.nixlore.dev>
References: <268800@nixpkgs.nixlore.dev> <268800.patch.3755aefcb911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268800#discussion_r1400114495
X-GitHub-Login: pschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/distrobox/default.nix b/pkgs/applications/virtualization/distrobox/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "distrobox";
> -  version = "1.5.0.2";
> +  version = "1.6.0";

Version 1.6.0.1 has been released:
```suggestion
  version = "1.6.0.1";
```
