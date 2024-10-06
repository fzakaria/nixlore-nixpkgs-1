From: "afermg" <afermg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: fix unpackPhase error
Date: Sun, 06 Oct 2024 01:39:53 +0000
Message-ID: <317780.c2395253699@nixpkgs.nixlore.dev>
In-Reply-To: <317780@nixpkgs.nixlore.dev>
References: <317780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317780#issuecomment-2395253699
X-GitHub-Login: afermg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> consider using `fetchzip` instead. This will require you to update the hash

That does not work:      
 >> do not know how to unpack source archive /private/tmp/nix-build-source.drv-0/bazarr.zip
