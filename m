From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: code-cursor
Date: Sun, 25 Aug 2024 22:14:11 +0000
Message-ID: <309541.c2309014397@nixpkgs.nixlore.dev>
In-Reply-To: <309541@nixpkgs.nixlore.dev>
References: <309541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309541#issuecomment-2309014397
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using : https://gist.github.com/lukalot/fcbf3216ad13b8303ab0947af0d5abd5 actually, i think this is a good start but i'm looking a way to deal with downloading the latest and breaking the sha256 all times at every cursor updates

I wrote the derivation with an [update script](https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript) that checks for a new version and requests an update. The `R Ryan-TM` bot updates the derivation with the new version number and hash automatically.

Could you give #337331 a thumbs-up reaction please? These upvotes will expedite getting it reviewed and into nixpkgs.
