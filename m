From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Mon, 11 Mar 2024 17:50:14 +0000
Message-ID: <294988.c1989071786@nixpkgs.nixlore.dev>
In-Reply-To: <294988@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#issuecomment-1989071786
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i don't actually know python, so i'm not much help here, but if such a fundamental issue as "how do we package for different python versions" isn't solved yet, then it sounds like this packaging method isn't ready.

I personally prefer the second approach, i.e. pin the version in `all-packages.nix` and remove the line to un-pin it. My point is that when it comes to the choice between keeping overriding interface consistent and avoiding `all-packages.nix`, the overriding interface consistency wins.
