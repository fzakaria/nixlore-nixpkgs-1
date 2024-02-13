From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 13 Feb 2024 07:40:36 +0000
Message-ID: <287236.rc1487343064@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1486842191@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1486842191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1487343064
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/netbird.nix b/nixos/tests/netbird.nix
> @@ -12,6 +12,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
>      };
>    };
>  
> +  # TODO: confirm DynamicUser is working if/after netbird server is implemented

yeah, but it is very much relevant for the test, there is no confirmation the client actually works until we have a server to connect to.
