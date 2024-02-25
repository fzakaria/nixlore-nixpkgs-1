From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] river-filtile: init at 1.2.1
Date: Sun, 25 Feb 2024 19:10:16 +0000
Message-ID: <291392.c1963032604@nixpkgs.nixlore.dev>
In-Reply-To: <291392@nixpkgs.nixlore.dev>
References: <291392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291392#issuecomment-1963032604
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another style of test suite we run is `nixpkgs-review`:
```
[~/Desktop]$ nix run <nixpkgs local root>#nixpkgs-review -- pr 291392
```
The number 291392 is, precisely, the number of PR you opened.
