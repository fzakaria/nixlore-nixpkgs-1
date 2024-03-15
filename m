From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-rfc-style: 0.5.0 -> 0.6.0
Date: Fri, 15 Mar 2024 23:05:47 +0000
Message-ID: <296268.c2000610066@nixpkgs.nixlore.dev>
In-Reply-To: <296268@nixpkgs.nixlore.dev>
References: <296268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296268#issuecomment-2000610066
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need to update this package anymore and will deprecate it when the first official release happens. It was only there to try out the style during the RFC. No changes to the style were done since it was last updated either, the version number is misleading (also not how the package is versioned, see `./package.nix` and the update script).
