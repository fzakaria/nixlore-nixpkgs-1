From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages.typescript-language-server
Date: Wed, 15 May 2024 10:30:49 +0000
Message-ID: <311638.c2112147893@nixpkgs.nixlore.dev>
In-Reply-To: <311638@nixpkgs.nixlore.dev>
References: <311638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311638#issuecomment-2112147893
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is weird, for me `nix build nixpkgs/2bbfcd0deebb8b3a8d2514e87746eb055982d08c#nodePackages.typescript-language-server` also works. It even works when I downgrade Nix to 2.18.1.

Do you get that `chown: changing permissions of ...: invalid argument` error for the other packages that failed to build for you?
