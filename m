From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: allow overriding the pnpm version
Date: Tue, 29 Apr 2025 09:40:08 +0000
Message-ID: <402770.c2838125516@nixpkgs.nixlore.dev>
In-Reply-To: <402770@nixpkgs.nixlore.dev>
References: <402770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402770#issuecomment-2838125516
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would have been much easier if fetchDeps wasn't defined in pnpm itself

I wouldn't mind changing this during the next release cycle. At the time I thought it was quite elegant, but I do recognise that it breaks some of the conventions in Nixpkgs.
