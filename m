From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: jdk for darwin/aarch64
Date: Wed, 12 Mar 2025 16:23:30 +0000
Message-ID: <387516.c2718439766@nixpkgs.nixlore.dev>
In-Reply-To: <387516@nixpkgs.nixlore.dev>
References: <387516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387516#issuecomment-2718439766
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Why must Apple depend on a proprietary IDE in order to just compile things...~~

If we can figure out how to package this without any dependency on XCode, then it would be golden. But as it stands, if it *requires* XCode, this isn't possible to my knowledge. At the very minimum, it couldn't be cached, and every user would have to compile it themselves.
