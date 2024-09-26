From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] postgresql: Implement automatic extension preloading
Date: Thu, 26 Sep 2024 17:13:38 +0000
Message-ID: <334365.r2331908451@nixpkgs.nixlore.dev>
In-Reply-To: <334365@nixpkgs.nixlore.dev>
References: <334365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334365#pullrequestreview-2331908451
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have an opinion on the modules part, since I only use nixpkgs, not NixOS.

I wondered whether an extension could provide multiple shared preload libraries (and thus a simple string wouldn't be enough) - but when I searched github and tested a random sample, I couldn't find any.

In general, metadata about extension and enabling some kind of "discoverability" is not bad, I guess.
