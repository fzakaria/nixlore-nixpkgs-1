From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lincity_ng: game does not start
Date: Sun, 21 Jan 2024 23:23:56 +0000
Message-ID: <282687.c1902801317@nixpkgs.nixlore.dev>
In-Reply-To: <282687@nixpkgs.nixlore.dev>
References: <282687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282687#issuecomment-1902801317
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, physfs pinning is supposed to fix exactly stuff like that…

Workaround: remove the file with the name ~/.lincity-ng and create a directory

As upstream seems to have very recently gained a new maintainer and a new release, I guess the proper fix will need to be investigated starting with bumping the version and unpinning physfs…
