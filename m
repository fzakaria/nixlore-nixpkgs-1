From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: search for fonts in NixOS-specific paths
Date: Wed, 29 May 2024 18:35:42 +0000
Message-ID: <315048.c2138032395@nixpkgs.nixlore.dev>
In-Reply-To: <315048@nixpkgs.nixlore.dev>
References: <315048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315048#issuecomment-2138032395
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, this does not seem to fix the issue:

```
[nix-shell:~/.cache/nixpkgs-review/pr-315048-1]$ Ladybird
24010.627 WebContent(54903): FontDatabase::load_all_fonts_from_uri('file:///run/current-system/sw/share/X11/fonts'): open: No such file or directory (errno=2)
24010.627 WebContent(54903): FontDatabase::load_all_fonts_from_uri('file:///usr/share/fonts'): open: No such file or directory (errno=2)
24010.627 WebContent(54903): FontDatabase::load_all_fonts_from_uri('file:///usr/local/share/fonts'): open: No such file or directory (errno=2)
24010.652 RequestServer(54904): Loaded 318 of 318 (100%) provided CA Certificates
```
