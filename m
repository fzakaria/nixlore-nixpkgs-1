From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python2Packages.wcwidth: fix build
Date: Wed, 28 Feb 2024 08:10:35 +0000
Message-ID: <292007.c1968439559@nixpkgs.nixlore.dev>
In-Reply-To: <292007@nixpkgs.nixlore.dev>
References: <292007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292007#issuecomment-1968439559
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ofborg build python2Packages.wcwidth

Hey thank you for the quick response! I guess ofborg would not be helpful though, as python2 has been marked insecure. I tried building locally with `config.allowInsecure` and it seems to be working fine.

**Update:** just discovered that `nixpkgs-review` has a flag to override`nixpkgs.config`. Running a CI build now with `config.allowInsecure`.
