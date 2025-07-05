From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Rename murmur package and module to mumble-server
Date: Sat, 05 Jul 2025 18:14:49 +0000
Message-ID: <417105.c3039520063@nixpkgs.nixlore.dev>
In-Reply-To: <417105@nixpkgs.nixlore.dev>
References: <417105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417105#issuecomment-3039520063
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You may have missed renaming `nixos/modules/services/networking/murmur.nix`.
> 
> Will work on that on the weekend.

🎉

> I will just add a note to 25.11 that `murmur` got deprecated and will be removed in 26.05. I've added an alias pointing to mumble-server for compatibility.

I haven''t yet found out how the deprecation workflow works in nix, do you know about a documentation about it that you like?
