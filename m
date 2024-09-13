From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't override Python when used with `withPackages` or `buildEnv`
Date: Fri, 13 Sep 2024 23:35:03 +0000
Message-ID: <341482.c2350703976@nixpkgs.nixlore.dev>
In-Reply-To: <341482@nixpkgs.nixlore.dev>
References: <341482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341482#issuecomment-2350703976
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are some more overrides that fail:
```
((pkgs.python311.override { self = pkgs.python311; })
.withPackages (pp: with pp; [pkgs.pyperformance])).override { python = pkgs.python311;}
```
