From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.immunotation: cache external URLs
Date: Sat, 20 Apr 2024 06:44:35 +0000
Message-ID: <303724.c2067578938@nixpkgs.nixlore.dev>
In-Reply-To: <303724@nixpkgs.nixlore.dev>
References: <303724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303724#issuecomment-2067578938
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could use an archive.org snapshot as a source. There are small changes from time to time, but these probably don't affect the list of valid geographical regions, only some count values, which are not needed by the script at this stage. However, it should be updated once in a while to a new snapshot. I'd prefer to move this whole connection stuff to .onLoad, like in many other packages. I don't see why not. It's just not very straightforward to do in nix.

https://web.archive.org/web/diff/20231207065757/20240205120933/www.allelefrequencies.net/hla6006a.asp
