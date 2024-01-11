From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.1-25 -> 7.1.1-26
Date: Thu, 11 Jan 2024 12:42:12 +0000
Message-ID: <279687.c1887082627@nixpkgs.nixlore.dev>
In-Reply-To: <279687@nixpkgs.nixlore.dev>
References: <279687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279687#issuecomment-1887082627
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The high number of dependencies seems to stem from `desktopToDarwinBundle` which is used by `mupdf` -> `python3Packages.pikepdf` -> `python3Packages.cairocffi`.
