From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mysql-workbench
Date: Sat, 21 Jun 2025 17:34:03 +0000
Message-ID: <418803.c2993689342@nixpkgs.nixlore.dev>
In-Reply-To: <418803@nixpkgs.nixlore.dev>
References: <418803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418803#issuecomment-2993689342
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting.

Seems like some symbol was changed in python 3.13.
Overriding `python3Packages` with `python312Packages` is a good temporary solution.

Hopefully they release a new version that has python 3.13 support soon.
