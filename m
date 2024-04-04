From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pypy3
Date: Thu, 04 Apr 2024 20:48:16 +0000
Message-ID: <301498.c2038187867@nixpkgs.nixlore.dev>
In-Reply-To: <301498@nixpkgs.nixlore.dev>
References: <301498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301498#issuecomment-2038187867
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, i found the PR using `git bisect` that introduced the pypy build faiure: Turns out it is https://github.com/NixOS/nixpkgs/pull/297628
