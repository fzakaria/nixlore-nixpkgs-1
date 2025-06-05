From: "Blatzar" <Blatzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Thu, 05 Jun 2025 22:19:20 +0000
Message-ID: <406725.c2946555780@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2946555780
X-GitHub-Login: Blatzar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please don't be offended if my guess is wrong.
> Did you use AI/LLMs to write this pull request?
> Considering this is your first PR, a lot of stuff just feels very off.

A lot of the weird mistakes probably come from my [initial build](https://github.com/NordSecurity/nordvpn-linux/issues/355#issuecomment-2480381945). It was made to build by any means necessary, which meant using some (probably) very weird first working solutions I could find on google (like buildFHSEnv). buildGoModule had `buildGoModule rec {` in the [example](https://nixos.wiki/wiki/Go) so that was used, and so on.

The author is likely not using AI, it was just me building a very amateurish base. Sorry :sweat:
