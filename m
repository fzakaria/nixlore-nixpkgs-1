From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/iso-image: Consolidate ISOs Using Specialisations.
Date: Fri, 06 Dec 2024 04:56:17 +0000
Message-ID: <355893.c2522129255@nixpkgs.nixlore.dev>
In-Reply-To: <355893@nixpkgs.nixlore.dev>
References: <355893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355893#issuecomment-2522129255
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how far you're planning on upgrading `nixos-generate-config`, but another option could be add all the options currently supported by the graphical installer to `nixos-generate-config` (like `--desktop=gnome/kde`) and then use `nixos-generate-config` within calamares instead of the current custom snippets.
