From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Librewolf 120.0-1 remote does not work
Date: Sat, 02 Dec 2023 03:38:27 +0000
Message-ID: <271582.c1837025389@nixpkgs.nixlore.dev>
In-Reply-To: <271582@nixpkgs.nixlore.dev>
References: <271582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271582#issuecomment-1837025389
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an upstream issue: https://codeberg.org/librewolf/issues/issues/1673

It looks like the dbus name patch was missing some stuff/broken for 120. This should be fixed in 120.0-2.
