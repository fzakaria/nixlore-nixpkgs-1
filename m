From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Proton Pass Linux client
Date: Thu, 06 Jun 2024 19:56:26 +0000
Message-ID: <317799.c2153304564@nixpkgs.nixlore.dev>
In-Reply-To: <317799@nixpkgs.nixlore.dev>
References: <317799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317799#issuecomment-2153304564
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Hmmm... looks like they use Yarn but don't ship their own yarn.lock file. We might have to vendor that, which is *annoying* but not impossible to do~~ Actually the have a global lockfile for the entire monorepo
