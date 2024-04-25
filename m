From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.terra on darwin
Date: Thu, 25 Apr 2024 17:04:00 +0000
Message-ID: <305013.c2077759034@nixpkgs.nixlore.dev>
In-Reply-To: <305013@nixpkgs.nixlore.dev>
References: <305013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305013#issuecomment-2077759034
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like some kind of warning, bcz a recommended package is missing. If you create a shell with codetools included, it should go away, no?
