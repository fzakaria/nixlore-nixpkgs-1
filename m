From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrio-desktop: 8.0.0 -> 9.0.0
Date: Tue, 26 Mar 2024 06:44:29 +0000
Message-ID: <296454.c2019509622@nixpkgs.nixlore.dev>
In-Reply-To: <296454@nixpkgs.nixlore.dev>
References: <296454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296454#issuecomment-2019509622
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a new commit.

1. Tetrio plus has been removed since it's not supported on version 9.
2. The binary is now `tetrio`
3. Package moved to `pkgs/by-name`
 
I also tested to download the `.tar.gz`  instead, but there's no desktop file in it sadly.

@wackbyte let me know if you're OK with this version. I tested it locally without any trouble.
