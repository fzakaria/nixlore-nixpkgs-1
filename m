From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Wed, 15 May 2024 12:59:29 +0000
Message-ID: <311299.c2112454203@nixpkgs.nixlore.dev>
In-Reply-To: <311299@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#issuecomment-2112454203
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Question: Is the Nix indentation mechanism and function still necessary if you pass the resulting PHP code through PHP-CS-Fixer?
> If we decide including PHP-CS-Fixer in the closure is fine, then Nix indentation mechanism is pointless. If we decide that the former is too heavy, then doing basic formatting ourselves would be preferred.

I'm a bit confused, why format auto-generated file at all?
