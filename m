From: "tombl" <tombl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.apprise
Date: Sun, 06 Oct 2024 19:04:10 +0000
Message-ID: <346894.c2395546426@nixpkgs.nixlore.dev>
In-Reply-To: <346894@nixpkgs.nixlore.dev>
References: <346894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346894#issuecomment-2395546426
X-GitHub-Login: tombl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just encountered this too, looks like apprise has [quite a few flaky tests](https://github.com/NixOS/nixpkgs/blob/d20f08c6c66a1980627ec363ee25444b8d8bc58b/pkgs/development/python-modules/apprise/default.nix#L60), and this one should probably be skipped too.
