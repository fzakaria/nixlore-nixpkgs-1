From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodePackages.typescript-language-server
Date: Tue, 14 May 2024 17:38:09 +0000
Message-ID: <311638.c2110779388@nixpkgs.nixlore.dev>
In-Reply-To: <311638@nixpkgs.nixlore.dev>
References: <311638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311638#issuecomment-2110779388
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this failure. I have tried `nix build nixpkgs/e0da498ad77a#nodePackages.typescript-language-server` and the command you provided (with an extra -I because nix-build was complaining it can't find <unstable> file)  which builds the package without any errors.

This doesn't seem like a package specific issue, my guess is it's an issue with Nix. Can you try updating your channel, and build this package with Nix 2.18.2?
