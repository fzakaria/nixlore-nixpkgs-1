From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 2.38.0 -> 2.39.0
Date: Mon, 05 May 2025 11:14:56 +0000
Message-ID: <402472.c2850668237@nixpkgs.nixlore.dev>
In-Reply-To: <402472@nixpkgs.nixlore.dev>
References: <402472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402472#issuecomment-2850668237
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RossSmyth I understand what you are saying. At the same time, it doesn't make it any less stupid. Why don't we define in another file what the tbb from all-packages.nix is as well. And in that other file it's still not what it means because it's defined in another 2 files both with something different, so anyone that looks at the mold package.nix cannot know what the things in it mean because they are defined to something else somewhere else.

Because overriding a generic attribute is easier than overriding a specific "versioned" attribute, which is a hack by the way. This is pretty much a nitpick because we don't have anything about this in contribution guidelines, so I'll merge it as is.
