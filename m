From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: recommend & redirect to pkgs/by-name in versioning section
Date: Wed, 14 Aug 2024 05:33:00 +0000
Message-ID: <334413.c2287889737@nixpkgs.nixlore.dev>
In-Reply-To: <334413@nixpkgs.nixlore.dev>
References: <334413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334413#issuecomment-2287889737
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't work very well in general, see [`master`/pkgs/by-name/README.md#recommendation-for-new-packages-with-multiple-versions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md?rgh-link-date=2024-08-13T17%3A12%3A25Z#recommendation-for-new-packages-with-multiple-versions)
> 
> Related: [discourse.nixos.org/t/rfc-for-multiversioned-packages/50532](https://discourse.nixos.org/t/rfc-for-multiversioned-packages/50532)

I understand there are multiple ways of adding versioned packages, but I don't understand what exactly is it that "this doesn't work"? Are you talking about sharing Nix expressions between the different versions? Which will not work if you also have to make directories refer to each other, and that is not allowed? I can modify the docs to mention that issue with `pkgs/by-name`...

In general, there is some duplicate content between the `pkgs`' `README.md` and `pkgs/by-name` README...
