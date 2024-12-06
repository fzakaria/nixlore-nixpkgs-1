From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/iso-image: Consolidate ISOs Using Specialisations.
Date: Fri, 06 Dec 2024 04:50:36 +0000
Message-ID: <355893.c2522123081@nixpkgs.nixlore.dev>
In-Reply-To: <355893@nixpkgs.nixlore.dev>
References: <355893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355893#issuecomment-2522123081
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @vlinkz My only remaining concern with this PR before marking ready for review is that I don't think the graphical installer will automatically select the latest kernel when that specialisation is booted. Do you have any ideas for how to fix that?

`/etc/nixos-generate-config.conf` has the specialisation config for the booted session right? We can just parse that file and add the option as needed within the calamares module.
