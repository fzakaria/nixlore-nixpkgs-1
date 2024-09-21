From: "benbot" <benbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aider dependency issue causes crash
Date: Sat, 21 Sep 2024 15:55:02 +0000
Message-ID: <342572.c2365234436@nixpkgs.nixlore.dev>
In-Reply-To: <342572@nixpkgs.nixlore.dev>
References: <342572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342572#issuecomment-2365234436
X-GitHub-Login: benbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > we have to wait for the dependencies to be updated upstream unfortunately
> 
> Why don't you use `packageOverrides`?

it's not so simple for python packages. each one is a forest of carefully balanced dependencies.
