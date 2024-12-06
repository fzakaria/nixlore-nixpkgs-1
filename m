From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/iso-image: Consolidate ISOs Using Specialisations.
Date: Fri, 06 Dec 2024 05:27:40 +0000
Message-ID: <355893.c2522173631@nixpkgs.nixlore.dev>
In-Reply-To: <355893@nixpkgs.nixlore.dev>
References: <355893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355893#issuecomment-2522173631
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That said, I *hadn't* originally been planning to upgrade `nixos-generate-config` much at all. So maybe to start with we just leave it the way it is (except TOML) and parse the kernel option in calamares. We can make it fancy later.
