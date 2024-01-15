From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csharp-ls: add darwin platforms
Date: Mon, 15 Jan 2024 12:33:40 +0000
Message-ID: <281005.c1892094036@nixpkgs.nixlore.dev>
In-Reply-To: <281005@nixpkgs.nixlore.dev>
References: <281005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281005#issuecomment-1892094036
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess that we should just get rid of the `platforms = ` line entirely.

Reading here, https://ryantm.github.io/nixpkgs/stdenv/meta/#var-meta-platforms: 
> If no platform is specified, the package does not have prebuilt binaries.

Does this mean that hydra builds won't be cached, and users will have to build it every time? If yes, then I don't think it would be desirable to remove `meta.platforms` entirely.
