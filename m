From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnetCorePackages: ICU issues in several versions of NixOS
Date: Sun, 04 May 2025 00:52:35 +0000
Message-ID: <403945.c2848886771@nixpkgs.nixlore.dev>
In-Reply-To: <403945@nixpkgs.nixlore.dev>
References: <403945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403945#issuecomment-2848886771
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GGG-KILLER [This commit](https://github.com/NixOS/nixpkgs/commit/9daef8fef075e38d1be163470b43386a8ff6301a) was applied to nixos-24.11, but 24.11 still uses the old ICU.

That change just makes it easier to check which ICU dotnet is using, it doesn't affect the build for anything.

It is weird that unstable is unaffected but stable is. I misread and assumed unstable was affected instead. I'll change my approach to investigating this.
