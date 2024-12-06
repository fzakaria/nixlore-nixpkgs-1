From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/iso-image: Consolidate ISOs Using Specialisations.
Date: Fri, 06 Dec 2024 05:30:07 +0000
Message-ID: <355893.c2522175930@nixpkgs.nixlore.dev>
In-Reply-To: <355893@nixpkgs.nixlore.dev>
References: <355893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355893#issuecomment-2522175930
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Heck, we could rewrite `nixos-generate-config` in python or rust or something

Definitely a fan of that idea! But yeah definitely a longer term project.

> That said, I _hadn't_ originally been planning to upgrade `nixos-generate-config` much at all. So maybe to start with we just leave it the way it is (except TOML) and parse the kernel option in calamares. We can make it fancy later.

Sounds good, I'll work on a way for calamares to detect the file and modify the config accordingly.
