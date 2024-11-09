From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: 2023-final -> 2024.20241027
Date: Sat, 09 Nov 2024 18:57:10 +0000
Message-ID: <351790.rc1835488225@nixpkgs.nixlore.dev>
In-Reply-To: <351790.rc1835433118@nixpkgs.nixlore.dev>
References: <351790@nixpkgs.nixlore.dev> <351790.rc1835433118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351790#discussion_r1835488225
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix

I haven't checked, but I'm guessing that the new behavior could be caused by the new SDK (possibly now part of stdenv?). Perhaps, we could just leave it as-is for this PR.

In general, it's probably not such a bad user experience to let users use their system fonts. We could provide an option and document it to switch between the two options too.
