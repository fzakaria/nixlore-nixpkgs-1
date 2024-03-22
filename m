From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: refactor rust programs to remove dependancy on pkg-config
Date: Fri, 22 Mar 2024 23:34:48 +0000
Message-ID: <297610.c2016135655@nixpkgs.nixlore.dev>
In-Reply-To: <297610@nixpkgs.nixlore.dev>
References: <297610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297610#issuecomment-2016135655
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On what is this based? Is pkg-config that slow? Or did you benchmark this?

i have not benchmarked this, but i know `getenv` is going to be faster than `spawn`.

how much faster, i'm not sure.
