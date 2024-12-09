From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: implement overriding
Date: Mon, 09 Dec 2024 17:53:54 +0000
Message-ID: <358977.rc1876438448@nixpkgs.nixlore.dev>
In-Reply-To: <358977@nixpkgs.nixlore.dev>
References: <358977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358977#discussion_r1876438448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/bwScript.nix b/pkgs/build-support/build-fhsenv-bubblewrap/bwScript.nix

> The primary function has been moved to bwScript.nix to
> reduce the amount of indentation.

I don't agree with that one. Now we have single line file and a big one next to it. 👎🏼 

Edit: With the commit afterwards it is more justified but I am still undecided
