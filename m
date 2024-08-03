From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] await: 1.0.1 -> 1.0.2
Date: Sat, 03 Aug 2024 14:11:41 +0000
Message-ID: <331751.c2266724546@nixpkgs.nixlore.dev>
In-Reply-To: <331751@nixpkgs.nixlore.dev>
References: <331751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331751#issuecomment-2266724546
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> git actions allowed running freshly build app. So I just packaged them together. Don't know will it work for nix
> 
> https://github.com/slavaGanzin/await/releases/tag/v1.0.4

That means we would have to fetch 3 additional files in addition to a git repo, three more hashes to update :(

I would say keeping the duplicated files is not a bad thing, they do simplify packing for not only nixpkgs, but every distro out there.
