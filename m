From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GNOME updates 2024-01-09
Date: Tue, 09 Jan 2024 14:44:24 +0000
Message-ID: <279843.c1883180242@nixpkgs.nixlore.dev>
In-Reply-To: <279843@nixpkgs.nixlore.dev>
References: <279843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279843#issuecomment-1883180242
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved the libdex bump to https://github.com/NixOS/nixpkgs/pull/279847 because the [newly added](https://gitlab.gnome.org/GNOME/libdex/-/commit/659078d1159222330d054b347693f3549efdb703) test is probably [flaky](https://github.com/NixOS/nixpkgs/runs/20304452294) (and I can't reproduce locally yet).

@ofborg test gnome-xorg
