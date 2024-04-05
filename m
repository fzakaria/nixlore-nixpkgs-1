From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 16:32:23 +0000
Message-ID: <296134.c2040222060@nixpkgs.nixlore.dev>
In-Reply-To: <296134@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#issuecomment-2040222060
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh sorry I haven't updated the page before posting my previous reponse.

> We do use the nuget cli to get the sources, rather than parsing the xml.

doesn't give you source mapping 

> making restore deterministic

you can do that by enabling restore with lock files on a project/solution level.


>  Maybe convert nuget-to-nix into a C# program that uses Nuget packages to find the source for a given package? I could work on this if you all agree

I was also thinking about this, but wanted to go with F# script as you can run it via `writeFSharp` derivation
