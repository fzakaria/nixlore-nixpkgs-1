From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: trueseeing
Date: Wed, 17 Jan 2024 06:38:28 +0000
Message-ID: <281164.c1895082702@nixpkgs.nixlore.dev>
In-Reply-To: <281164@nixpkgs.nixlore.dev>
References: <281164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281164#issuecomment-1895082702
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems relevant: https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/40?page=2

Yeah, my nightly session of bisecting for `trueseeing` pointed to 8f3162f83fcccf26bf50c55ff960fd2dee5264b2, which is from #271586. I guess affected packages do have to be fixed one-by-one manually.
