From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: Build as a standalone without Python
Date: Fri, 22 Nov 2024 21:29:58 +0000
Message-ID: <358029.c2494863363@nixpkgs.nixlore.dev>
In-Reply-To: <358029@nixpkgs.nixlore.dev>
References: <358029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358029#issuecomment-2494863363
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But this should be the default behaviour, don't you think?

Then you have to fix the behavior 1042 other packages.
```
$ git grep buildPythonApplication pkgs/by-name/ | wc -l
1043
```
