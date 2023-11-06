From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mediawiki: fix nginx rewrites and pin php to 8.1
Date: Mon, 06 Nov 2023 21:51:48 +0000
Message-ID: <265506.c1796688436@nixpkgs.nixlore.dev>
In-Reply-To: <265506@nixpkgs.nixlore.dev>
References: <265506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265506#issuecomment-1796688436
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Assets and API are working for me, although I override the config instead of using your branch.
> 
> > this only happens to us (I would expect that other people also should see these errors)
> 
> Where these errors are supposed to show up, and are they related to the PHP version pinning?

No, they happend on both php versions: https://github.com/Mic92/nixos-wiki-infra/tree/main/modules/nixos-wiki
