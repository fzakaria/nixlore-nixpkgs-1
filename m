From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make the Logseq package accept command line arguments
Date: Sat, 03 Feb 2024 20:54:56 +0000
Message-ID: <284578.c1925453042@nixpkgs.nixlore.dev>
In-Reply-To: <284578@nixpkgs.nixlore.dev>
References: <284578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284578#issuecomment-1925453042
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know of any other solutions?

* use a shell alias
* `export NIXOS_OZONE_WL=1` in your bashrc
* add `(writeShellScriptBin "logseq" "${lib.getExe pkgs.logseq} --enable-features=UseOzonePlatform")` to `environment.systemPackages`
