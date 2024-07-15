From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strip NuGet.org signatures from downloaded nupkg files
Date: Mon, 15 Jul 2024 08:11:41 +0000
Message-ID: <326345.c2227927235@nixpkgs.nixlore.dev>
In-Reply-To: <326345@nixpkgs.nixlore.dev>
References: <326345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326345#issuecomment-2227927235
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next up:
* Get `nuget-to-nix` to check all available sources for each package and verify that the package is equal in all of them
* Have `nuget-to-nix` write out an additional field to the deps file, `sourceIndependentHash` or similar
