From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name: recommendations for multi-versioned packages
Date: Thu, 29 Feb 2024 02:33:57 +0000
Message-ID: <292214.c1970290855@nixpkgs.nixlore.dev>
In-Reply-To: <292214@nixpkgs.nixlore.dev>
References: <292214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292214#issuecomment-1970290855
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not directly related, but a thing that concerns me is that `darwin. apple_xyz_sdk.callPackage` that hinders by-name adoption, e.g. for tinycc.
