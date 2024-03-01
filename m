From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add gpu support for glances
Date: Fri, 01 Mar 2024 21:42:30 +0000
Message-ID: <292130.c1973964361@nixpkgs.nixlore.dev>
In-Reply-To: <292130@nixpkgs.nixlore.dev>
References: <292130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292130#issuecomment-1973964361
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `py3nvml` hasn't been maintained for years and hasn't been patched for nixos like `pynvml` is.
I'm not sure why `glances` uses that library, but it should be fairly easy to port the patch to `py3nvml`:
https://github.com/NixOS/nixpkgs/blob/068d4db604958d05d0b46c47f79b507d84dbc069/pkgs/development/python-modules/pynvml/default.nix#L20-L25
