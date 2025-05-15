From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update-source-version: escape ampersand in new url
Date: Thu, 15 May 2025 15:38:28 +0000
Message-ID: <407260.c2884277505@nixpkgs.nixlore.dev>
In-Reply-To: <407260@nixpkgs.nixlore.dev>
References: <407260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407260#issuecomment-2884277505
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New commit escapes `[` too.

I wanted to escape `]`, but `echo ']' | sed -re 's|[\]]|\\&|g'` outputs `]` instead of `\]`. I wonder why.
