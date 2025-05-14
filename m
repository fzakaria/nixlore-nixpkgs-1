From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.9.0 -> 8.0.1
Date: Wed, 14 May 2025 22:31:04 +0000
Message-ID: <405753.c2881739132@nixpkgs.nixlore.dev>
In-Reply-To: <405753@nixpkgs.nixlore.dev>
References: <405753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405753#issuecomment-2881739132
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that's all then the good news is that we were wrapping the main entrypoint and stuffing things into LD_LIBRARY_PATH already so adding libXcursor is a minimal change.
