From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] andromeda-gtk-theme: init at version 0-unstable-2024-03-04
Date: Sat, 09 Mar 2024 08:13:19 +0000
Message-ID: <294436.rc1518533632@nixpkgs.nixlore.dev>
In-Reply-To: <294436.patch.30baa5a96a54@nixpkgs.nixlore.dev>
References: <294436@nixpkgs.nixlore.dev> <294436.patch.30baa5a96a54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294436#discussion_r1518533632
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/andromeda-gtk-theme/default.nix b/pkgs/data/themes/andromeda-gtk-theme/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenvNoCC, fetchFromGitHub }:

```suggestion
{ lib, stdenvNoCC, fetchFromGitHub, gtk-engine-murrine }:
```
Should fix the error (haven't tested)
