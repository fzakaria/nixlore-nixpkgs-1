From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.boto: mark as broken
Date: Fri, 20 Sep 2024 01:42:33 +0000
Message-ID: <342395.c2362542364@nixpkgs.nixlore.dev>
In-Reply-To: <342395@nixpkgs.nixlore.dev>
References: <342395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342395#issuecomment-2362542364
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks NixOps, right? Maybe we should only disable it on 3.12, or are there really no NixOps users left?

(I had a WIP branch to remove it entirely, but stopped because of that.)
