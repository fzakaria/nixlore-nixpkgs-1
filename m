From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/iso-image: Consolidate ISOs Using Specialisations.
Date: Fri, 06 Dec 2024 05:25:36 +0000
Message-ID: <355893.c2522171718@nixpkgs.nixlore.dev>
In-Reply-To: <355893@nixpkgs.nixlore.dev>
References: <355893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355893#issuecomment-2522171718
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vlinkz Yea, I think unifying `nixos-generate-config` with the calamares installer would be a great step. Heck, we could rewrite `nixos-generate-config` in python or rust or something (to go with all the other `-ng` rewrites lately) and add options to this new `nixos-generate-config.conf` file so that calamares can just generate that file instead of generating nix expressions.

(Also, I should probably make it TOML instead of INI)
