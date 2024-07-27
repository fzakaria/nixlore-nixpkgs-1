From: "FERNANDOHYDE" <FERNANDOHYDE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bottles: Can't switch from "Library" to "Bottles" tab because `ca.desrt.dconf` dbus service is missing
Date: Sat, 27 Jul 2024 18:47:21 +0000
Message-ID: <270565.c2254225759@nixpkgs.nixlore.dev>
In-Reply-To: <270565@nixpkgs.nixlore.dev>
References: <270565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270565#issuecomment-2254225759
X-GitHub-Login: FERNANDOHYDE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this issue as well running wayland/plasma and adding 'programs.dconf.enable = true;' to my config did not fix the issue. I am still getting the same error as OP in bottles.
