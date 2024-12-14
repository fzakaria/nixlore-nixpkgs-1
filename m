From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: git rev parsing for .version-suffix prints unwanted errors
Date: Sat, 14 Dec 2024 18:17:55 +0000
Message-ID: <365222.c2543250848@nixpkgs.nixlore.dev>
In-Reply-To: <365222@nixpkgs.nixlore.dev>
References: <365222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365222#issuecomment-2543250848
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Instead of checking if the `.git` directory exists, I will probably just capture stderr that will avoid the error being shown.
> 
> Sounds good to me! Maybe you could still show the error in `-v` mode?

This would be unnecessary tricky. The output will show in the debug message anyway.
