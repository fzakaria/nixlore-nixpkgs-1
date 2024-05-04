From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DynamicUser services can not access dbus since systemd 255
Date: Sat, 04 May 2024 04:06:46 +0000
Message-ID: <297756.c2093997998@nixpkgs.nixlore.dev>
In-Reply-To: <297756@nixpkgs.nixlore.dev>
References: <297756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297756#issuecomment-2093997998
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently there's other regressions with the switch to dbus-broker too, I opened a PR with a revert for now in #307731.

Given the other comments here (particularly https://github.com/NixOS/nixpkgs/issues/297756#issuecomment-2013726099) and from testing on my system, this is actually *fixed* by dbus-broker.
