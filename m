From: "eldritch-cookie" <eldritch-cookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request for Haskell packages: `mark-unbroken.sh` script
Date: Tue, 12 Mar 2024 22:56:50 +0000
Message-ID: <293115.c1992710103@nixpkgs.nixlore.dev>
In-Reply-To: <293115@nixpkgs.nixlore.dev>
References: <293115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293115#issuecomment-1992710103
X-GitHub-Login: eldritch-cookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are 329 pages of 50 packages in hackage, deleting everything from broken.yaml and just rebuilding EVERYTHING is too wasteful.
A package will become unbroken only by a fix on nixpkgs in which case we probably can manually remove it or via an update on hackage in which case a new version will be released. A massive improvement would be to check if a new version is out and only then try to compile it.
I went to hackage and searched for `(ageOfLastUpload <= 2w)` this yielded 4 pages ie less than 200 packages received a new version in these 2 weeks. 200 packages to test every 2 weeks sounds reasonable
