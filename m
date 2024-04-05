From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-resolver: re-enable http module
Date: Fri, 05 Apr 2024 08:29:37 +0000
Message-ID: <301747.c2039239974@nixpkgs.nixlore.dev>
In-Reply-To: <301747@nixpkgs.nixlore.dev>
References: <301747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301747#issuecomment-2039239974
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified it built, which previously failed. I didn't run it (and there's no VM test to execute either), but considering https://github.com/NixOS/nixpkgs/pull/286822 added a (passing) test for lua http module imports and that the knot-resolver tests can now import it, it's probably safe to assume it should work :-)
