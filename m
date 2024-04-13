From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Basic flake.nix results in `error: attribute 'currentSystem' missing` on `nix build`
Date: Sat, 13 Apr 2024 04:04:07 +0000
Message-ID: <303736.c2053324695@nixpkgs.nixlore.dev>
In-Reply-To: <303736@nixpkgs.nixlore.dev>
References: <303736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303736#issuecomment-2053324695
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why should i be using `legacyPackages`? that sounds like... legacy code?

Because `legacyPackages` is for the legacy package method, the multi-level attribute way Nixpkgs does it. The regular packages is for your Flake's own packages.
