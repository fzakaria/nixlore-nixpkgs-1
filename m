From: "ChrisPWill" <ChrisPWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request:mergiraf
Date: Mon, 11 Nov 2024 23:46:10 +0000
Message-ID: <354822.c2469299537@nixpkgs.nixlore.dev>
In-Reply-To: <354822@nixpkgs.nixlore.dev>
References: <354822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354822#issuecomment-2469299537
X-GitHub-Login: ChrisPWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I checked it out on my main machine to have a look (sorry haven't had time to raise an actual PR) but it seems like the author forgot to commit the 0.2.0 lock file - see [the history here](https://codeberg.org/mergiraf/mergiraf/commits/tag/v0.2.0/Cargo.lock). I recommend one of three things:

* Generate a new lock file and follow the instructions on https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md to patch the old one
* Clone 0.2.1 on master and use the lock file currently committed there
* Get the 0.2.0 tag updated in the author's repo to include an up to date lock file
