From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gns3-server: fix ubridge support
Date: Fri, 12 Apr 2024 05:54:25 +0000
Message-ID: <303442.c2051029966@nixpkgs.nixlore.dev>
In-Reply-To: <303442@nixpkgs.nixlore.dev>
References: <303442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303442#issuecomment-2051029966
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately there seemed to many layers of problems hidden under each other, and it might be quite tricky to get GNS3 fully working with docker on NixOS.
> 

@dani0854 Thanks for the review.

I made a PR to fix the "Auxiliary console not available" error: https://github.com/NixOS/nixpkgs/pull/303472
