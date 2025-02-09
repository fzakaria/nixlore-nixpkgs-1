From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: rendering on Asahi Linux broken with `nixpkgs` version but works with `AppImage`
Date: Sun, 09 Feb 2025 11:54:07 +0000
Message-ID: <379886.c2646195430@nixpkgs.nixlore.dev>
In-Reply-To: <379886@nixpkgs.nixlore.dev>
References: <379886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379886#issuecomment-2646195430
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as far as i can tell, obsidian currently uses electron 33. in their [changelogs](https://obsidian.md/changelog/), they always note electron version bumps, the last one is 33.3.2 in [1.8.3](https://obsidian.md/changelog/2025-01-30-desktop-v1.8.3/).

while i can't test darwin (i don't own a device running it), i'll see whether pinning the electron version to 33 is an option. this used to be the case but was removed a while ago
