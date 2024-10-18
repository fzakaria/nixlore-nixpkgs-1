From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: inherit {base,extra}Modules
Date: Fri, 18 Oct 2024 08:06:40 +0000
Message-ID: <349163.c2421774237@nixpkgs.nixlore.dev>
In-Reply-To: <349163@nixpkgs.nixlore.dev>
References: <349163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349163#issuecomment-2421774237
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you repeat `imports = [ a b c d ... z ]` N times, or do you inject them at a level above

Preferably the first. That way it's clear what goes into the container. I guess the word I was looking for was _portability_; being able to reproduce it as part of a different system, which in this case is merely a different host.

If it's explicitly imported, it's easy to move the container to different host (with different `baseModules`) and get the same container `toplevel`.
