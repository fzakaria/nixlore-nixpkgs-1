From: "jfchevrette" <jfchevrette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: init at 1.2.35
Date: Wed, 10 Jan 2024 14:04:41 +0000
Message-ID: <279891.c1884910903@nixpkgs.nixlore.dev>
In-Reply-To: <279891@nixpkgs.nixlore.dev>
References: <279891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279891#issuecomment-1884910903
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @AndersonTorres 

In c6751b0 I removed comments and moved attributes around a bit so related attributes are together (to be best of my knowledge). I also removed `doCheck = !stdenv.isDarwin` in favor of `__darwinAllowLocalNetworking` so that tests will work on darwin when sandbox is enabled
