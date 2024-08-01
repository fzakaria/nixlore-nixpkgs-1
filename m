From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [WIP] noto-fonts: build from source
Date: Thu, 01 Aug 2024 14:51:57 +0000
Message-ID: <331341.c2263275537@nixpkgs.nixlore.dev>
In-Reply-To: <331341@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341#issuecomment-2263275537
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Definitely slower than just downloading font, but better than trusting random binary's from the internet.

Well, to get into a long digression, they are from Google, so not "random". I sure wish I didn't have to trust binary drivers to use my phone either, but that's life. For me it is more about transparency in the toolchain. If you can't build it you can't reproduce it or make changes. Whereas, if there is a Nix script, I know pretty much exactly what I have to do: `nix-shell -A noto-fonts`.
