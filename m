From: "rcmlz" <rcmlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Thu, 06 Jun 2024 08:47:46 +0000
Message-ID: <316431.c2151747056@nixpkgs.nixlore.dev>
In-Reply-To: <316431@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#issuecomment-2151747056
X-GitHub-Login: rcmlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a good idea. However, I am not sure if that approach is a stable enough solution for a 150MB download file.

However, I took your advice and automated the creation of the archive using Github Actions and put the docs for that on the front page of [https://github.com/zero-overhead/tj](https://github.com/zero-overhead/tj).

That way we get booth a.) simple way to create an archive, b.) high availability and bandwidth in case a whole class of e.g. 24 pupils is running a ```nix-shell -p tigerjython``` simultaneously or, even better, uses the home-manager config supplied by the teacher ;-)

What do you think? Is that a way forward?

PS: I recon I could even extend this GH action to update the package.nix, test it and send a pull request. But that would be an optimization I would only consider later, and for sources that release frequently new versions and were it is important to be up to date.

TigerJython is very mature (and I assume mostly used in schools in the DACH area anyway). Using an older version is not a security risk - pupils just might not be able to connect the latest Robot or Platform or use the new actor X on model Y.
