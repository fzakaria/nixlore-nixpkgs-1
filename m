From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape crashes on start-up when wacom tablet is plugged
Date: Sat, 14 Dec 2024 22:51:33 +0000
Message-ID: <365168.c2543367402@nixpkgs.nixlore.dev>
In-Reply-To: <365168@nixpkgs.nixlore.dev>
References: <365168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365168#issuecomment-2543367402
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like https://gitlab.com/inkscape/inkscape/-/issues/4649, which should be fixed in Inkscape 1.4 (https://github.com/NixOS/nixpkgs/pull/348253), already in nixos-unstable.

Not sure if we can backport the update, though.
