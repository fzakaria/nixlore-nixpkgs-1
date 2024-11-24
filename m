From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: fix `hasNoMaintainers` for missing `maintainers` attr
Date: Sun, 24 Nov 2024 15:30:59 +0000
Message-ID: <357674.c2496065212@nixpkgs.nixlore.dev>
In-Reply-To: <357674@nixpkgs.nixlore.dev>
References: <357674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357674#issuecomment-2496065212
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you expand on what you mean by
> 
> > Could add a check if it's got outputMode set and skip when it does.

`outputMode` is essentially the main attribute which tells Nix the derivation has a fixed output which all fetchers have a fixed output. The only thing to figure out will be trivial builders.
