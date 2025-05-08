From: "dcasier" <dcasier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pdns-recursor: generate configuration in YAML
Date: Thu, 08 May 2025 16:49:38 +0000
Message-ID: <377801.c2863691306@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801#issuecomment-2863691306
X-GitHub-Login: dcasier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What added value do you see in returning the old options?
> 
> They are the most common settings: I think it's useful to have short-named aliases in the top-level (`dns.port` → `settings.incoming.port`), besides we don't cause unnecessary breaking changes.
> 
> Ironically supporting them requires less code that deprecating them (all those `mkRenamedOptionModule`).

There's a radical change in version 5.
Is it reasonable to violate the original product documentation?
