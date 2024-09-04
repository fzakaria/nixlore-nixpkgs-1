From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spaces in path crash nix
Date: Wed, 04 Sep 2024 20:00:01 +0000
Message-ID: <340356.c2336414485@nixpkgs.nixlore.dev>
In-Reply-To: <340356@nixpkgs.nixlore.dev>
References: <340356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340356#issuecomment-2336414485
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is a Nix issue. The error comes from the derivation's `builder` executable, which seems not to escape the path that it gets from wherever. Almost certainly this is a devenv bug. Closing until evidence shows we're responsible.
