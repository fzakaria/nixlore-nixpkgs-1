From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: isponsorblocktv: relaxed aiohttp dependency causes runtime error
Date: Tue, 11 Feb 2025 12:51:07 +0000
Message-ID: <370525.c2650732021@nixpkgs.nixlore.dev>
In-Reply-To: <370525@nixpkgs.nixlore.dev>
References: <370525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370525#issuecomment-2650732021
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is broken on unstable/master, can you check if https://github.com/NixOS/nixpkgs/pull/381148 fixes your issue?

Edit: that doesn't fix this issue unfortunately
