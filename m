From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Thu, 02 Nov 2023 18:34:32 +0000
Message-ID: <265056.rc1380628404@nixpkgs.nixlore.dev>
In-Reply-To: <265056.r1711004325@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev> <265056.r1711004325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#discussion_r1380628404
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/mouse-actions/default.nix b/pkgs/tools/inputmethods/mouse-actions/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, fetchFromGitHub, rustPlatform, pkg-config, virtualgl, xorg, libevdev }:

```suggestion
{ lib
, fetchFromGitHub
, rustPlatform
, pkg-config
, virtualgl
, libX11
, libXi
, libXtst
, libevdev
}:

```
