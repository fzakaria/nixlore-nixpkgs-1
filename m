From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: 2.7.1 -> 2.7.2
Date: Sat, 13 Jul 2024 11:58:31 +0000
Message-ID: <323327.c2226875728@nixpkgs.nixlore.dev>
In-Reply-To: <323327@nixpkgs.nixlore.dev>
References: <323327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323327#issuecomment-2226875728
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > cloudcompare fails on master https://hydra.nixos.org/build/266323881
> 
> cloudcompare failure is not caused by this PR - this package has wrong `src.hash`

Fixed in https://github.com/NixOS/nixpkgs/pull/326801
