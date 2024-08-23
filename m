From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchYarnDeps: fix by deduplicating requests
Date: Fri, 23 Aug 2024 17:42:30 +0000
Message-ID: <336784.c2307534608@nixpkgs.nixlore.dev>
In-Reply-To: <336784@nixpkgs.nixlore.dev>
References: <336784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336784#issuecomment-2307534608
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm specifically talking about `nix-prefetch-git` from the `nix-prefetch-scripts` package btw since this is the once `fetchYarnDeps` is using, in case that makes a difference.
