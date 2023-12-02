From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jiten
Date: Sat, 02 Dec 2023 07:29:54 +0000
Message-ID: <271600.c1837073990@nixpkgs.nixlore.dev>
In-Reply-To: <271600@nixpkgs.nixlore.dev>
References: <271600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271600#issuecomment-1837073990
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not a Python expert but the error message suggests to me that one of the libraries used by the test has changed its API

the thing is, i think this is probably a stdlib `Cookie`, which makes it extremely confusing why it could possibly be missing that attribute
