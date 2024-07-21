From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.torch: use binary package for installation
Date: Sun, 21 Jul 2024 20:12:05 +0000
Message-ID: <328980.c2241761245@nixpkgs.nixlore.dev>
In-Reply-To: <328980@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980#issuecomment-2241761245
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also saw this PR: https://github.com/NixOS/nixpkgs/pull/273536

which instead builds the package from source. The advantage of using the official prebuilt binaries though is a faster installation and no issues with cuda mismatch.

@PhDyellow what do you think?
