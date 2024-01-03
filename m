From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GDM/Gnome: make login screen icon configurable
Date: Wed, 03 Jan 2024 17:08:44 +0000
Message-ID: <278516.c1875695277@nixpkgs.nixlore.dev>
In-Reply-To: <278516@nixpkgs.nixlore.dev>
References: <278516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278516#issuecomment-1875695277
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not necessary. You should be able to customize it without touching the derivation by changing the `logo` key from `org.gnome.login-screen` schema using `programs.dconf.profiles.gdm.databases` NixOS option.
