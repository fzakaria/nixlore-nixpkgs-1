From: "phntxx" <phntxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invidious: Stopped working with inv-sig-helper?
Date: Sun, 27 Jul 2025 21:34:02 +0000
Message-ID: <415116.c3124739602@nixpkgs.nixlore.dev>
In-Reply-To: <415116@nixpkgs.nixlore.dev>
References: <415116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415116#issuecomment-3124739602
X-GitHub-Login: phntxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I set the `services.invidious.package` attribute to a version of invidious before the upgrade (namely from the commit `github:NixOS/nixpkgs/8406224e30c258025cb8b31704bdb977a8f1f009`). perhaps it would be a good idea to revert the upgrade for now.

Awesome, took a while for me to figure out how to do this exactly, but this fixed it right up for me! Thank you very much!
