From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add high-level gsettings module
Date: Wed, 02 Oct 2024 13:44:34 +0000
Message-ID: <321438.c2388683576@nixpkgs.nixlore.dev>
In-Reply-To: <321438@nixpkgs.nixlore.dev>
References: <321438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321438#issuecomment-2388683576
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of `program.gsettings` or `program.dconf`, wouldn't we rather move this into something like `services.xserver.desktopManager.gnome` with either `.gsettings` or `.gsettingsOverride`, or even `.gsettings` that would than have a bunch of attributes along with `.gsettings.extraConfig` for any deep config.
