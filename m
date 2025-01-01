From: "Laurent2916" <Laurent2916@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeberg-pages: embed correct version number via ldflags
Date: Wed, 01 Jan 2025 17:29:14 +0000
Message-ID: <369999.c2567087241@nixpkgs.nixlore.dev>
In-Reply-To: <369999@nixpkgs.nixlore.dev>
References: <369999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369999#issuecomment-2567087241
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm the version is now correct:
```bash
[nix-shell:~/.cache/nixpkgs-review/pr-369999-8]$ pages --version
pages-server version 6.2
```
