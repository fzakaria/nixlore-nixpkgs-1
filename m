From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-24.11] qrencode: fix build failure
Date: Sat, 24 May 2025 17:29:50 +0000
Message-ID: <410581.c2906943196@nixpkgs.nixlore.dev>
In-Reply-To: <410581@nixpkgs.nixlore.dev>
References: <410581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410581#issuecomment-2906943196
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please format with nix fmt. Also, please use -x when backporting changes.
> 
> https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes

I am fixing the build failures. 

I can't cherry pick because the file is different between the two branches.
