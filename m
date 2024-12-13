From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: add option `hardware.enableAllHardware`
Date: Fri, 13 Dec 2024 05:10:40 +0000
Message-ID: <364479.rc1883301681@nixpkgs.nixlore.dev>
In-Reply-To: <364479.rc1882266423@nixpkgs.nixlore.dev>
References: <364479@nixpkgs.nixlore.dev> <364479.rc1882266423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364479#discussion_r1883301681
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix

I lean towards not doing that, as this would make a lot of noise, while there is no real need to deprecate it.
