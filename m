From: "gmemstr" <gmemstr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: update to latest
Date: Tue, 09 Apr 2024 09:27:11 +0000
Message-ID: <301509.c2044552185@nixpkgs.nixlore.dev>
In-Reply-To: <301509@nixpkgs.nixlore.dev>
References: <301509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301509#issuecomment-2044552185
X-GitHub-Login: gmemstr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I would love to, unfortunately [the package](https://github.com/cloudflare/workers-sdk) I *do* want to migrate uses pnpm which isn't natively supported https://github.com/NixOS/nixpkgs/issues/231513 (I guess we could vendor a lockfile, but I haven't gotten that far yet)
