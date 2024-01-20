From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Sat, 20 Jan 2024 12:01:25 +0000
Message-ID: <276695.c1902076604@nixpkgs.nixlore.dev>
In-Reply-To: <276695@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#issuecomment-1902076604
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit complicated but short answer is no.

If we didn't pin the packages in python-package.nix then we'd fallback on most python modules being automatically upgraded by the bot ryantm but it's best to pin them to ensure the builds always works even if upstream releases beta packages.

I've been working on a script to generate the pinned python package (nix code) from the tag of the requirements for every azure-cli release but I haven't finished yet.
