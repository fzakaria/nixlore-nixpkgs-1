From: "Pizmovc" <Pizmovc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages: Update packages and add the new packages as well
Date: Sun, 28 Jul 2024 13:58:23 +0000
Message-ID: <328924.c2254528731@nixpkgs.nixlore.dev>
In-Reply-To: <328924@nixpkgs.nixlore.dev>
References: <328924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328924#issuecomment-2254528731
X-GitHub-Login: Pizmovc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still don't know if we even need that fetcher fwiw: [#326947 (comment)](https://github.com/NixOS/nixpkgs/pull/326947#issuecomment-2241715275)

I guess that decision to replace the fetcher can be made later. I think we should still include `nix` in the shell and I would argue that the script should always work with the latest one, if not the script should be updated to make it so. At least until a decision is made to replace the fetcher in some way.

I've updated the packages again and I feel like this PR can be merged as is. Can you take a look/approve/merge @Ma27? :pray:
