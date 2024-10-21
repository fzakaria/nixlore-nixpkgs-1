From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orange Data Mining getting permission problem in Add-on installation
Date: Mon, 21 Oct 2024 02:20:05 +0000
Message-ID: <350125.c2425422051@nixpkgs.nixlore.dev>
In-Reply-To: <350125@nixpkgs.nixlore.dev>
References: <350125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350125#issuecomment-2425422051
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python by default installs stuff globally but in this situation globally is inside the nix store and the nix store is read only no exceptions.

This is a current limitation. One would need to bring and nix all the orange plugins into the environment from Nix so Orange detects them and don't ask you to install by using it's internal tool. 

In the current situation I'd suggest you to install Orange in a Conda environment, it would be easier and less messy at the end of the day.
