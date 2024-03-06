From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.heist: not broken
Date: Wed, 06 Mar 2024 15:28:39 +0000
Message-ID: <283858.c1981134778@nixpkgs.nixlore.dev>
In-Reply-To: <283858@nixpkgs.nixlore.dev>
References: <283858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283858#issuecomment-1981134778
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sorry. We are currently in the process of bumping to ghc 9.6 this will take another one to three weeks to land in master.
We don’t backport to 23.11 by default because it is normally a lot of manual work.
