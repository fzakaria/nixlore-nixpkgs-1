From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.formbox: 0.4.1 -> 0.4.3
Date: Sat, 21 Oct 2023 00:00:11 +0000
Message-ID: <262409.r1691017090@nixpkgs.nixlore.dev>
In-Reply-To: <262409@nixpkgs.nixlore.dev>
References: <262409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262409#pullrequestreview-1691017090
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Verified the new hompage and src location via pypi

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function

It seems `lib/python3.10/site-packages/formbox.py` is marked executable, could you `chmod -x` it?
