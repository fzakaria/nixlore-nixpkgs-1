From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {citra,yuzuPackages}: remove package
Date: Tue, 05 Mar 2024 11:45:26 +0000
Message-ID: <293312.c1978575607@nixpkgs.nixlore.dev>
In-Reply-To: <293312@nixpkgs.nixlore.dev>
References: <293312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293312#issuecomment-1978575607
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This feels a bit premature. There was no ruling that Yuzu is illegal. The out of court settlement, from my understanding, is mostly based on the situation that the company developing Yuzu took money for early access releases that specifically supported a yet unreleased game and also did not forbid discussion of piracy on their private Discord. I feel like for now it may make more sense to point this to a fork that contains the commits references from nixpkgs, and maybe switch it to a more active community maintained one once such is established. As Yuzu itself is GPL licensed, it will not disappear anytime soon.

IMO, the repository will not come back. If there is a maintained fork that gets traction, we can introduce it to `nixpkgs`, but for now it doesn't make sense to keep it regardless of the court settlement.

Or for an example, https://github.com/libretro/citra still exists, so it doesn't make sense to remove `libretro.citra` because upstream still exist. But for `yuzu` and `citra` themselves, the upstream is dead so we should also delete and deprecate the packages.
