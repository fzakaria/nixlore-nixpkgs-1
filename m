From: "cogsandsquigs" <cogsandsquigs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: whatsapp-for-mac on aarch64-darwin does not build
Date: Fri, 21 Feb 2025 09:29:57 +0000
Message-ID: <364195.c2674035015@nixpkgs.nixlore.dev>
In-Reply-To: <364195@nixpkgs.nixlore.dev>
References: <364195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364195#issuecomment-2674035015
X-GitHub-Login: cogsandsquigs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've figured out the issue: the current version that nixpkgs is pulling seems to be outdated or perhaps missing (version 2.24.23.82). Meanwhile, homebrew pulls a newer, working version (version 2.25.2.80). See these two URLs:

What nixpkgs pulls from: [https://web.whatsapp.com/desktop/mac_native/release/?version=2.24.23.82&extension=zip&configuration=Release&branch=relbranch](https://web.whatsapp.com/desktop/mac_native/release/?version=2.24.23.82&extension=zip&configuration=Release&branch=relbranch)
What homebrew pulls from: [https://web.whatsapp.com/desktop/mac_native/release/?version=2.25.2.80&extension=zip&configuration=Release&branch=relbranch](https://web.whatsapp.com/desktop/mac_native/release/?version=2.25.2.80&extension=zip&configuration=Release&branch=relbranch)

Still unsure why the nixpkgs version is outdated/lost/missing/incorrect though.
