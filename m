From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Mon, 10 Mar 2025 12:06:39 +0000
Message-ID: <384691.c2710363725@nixpkgs.nixlore.dev>
In-Reply-To: <384691@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#issuecomment-2710363725
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for potentially having misled you with my comments, @dwt, I must've confused some general clean-up work with preparations for a migration to `pkgs/by-name`.

For some context see:

* My [refactoring work on texinfo](https://github.com/NixOS/nixpkgs/pull/289690)
* and [infinisil's comment](https://github.com/NixOS/nixpkgs/pull/287918#issuecomment-1939243084) regarding package sets in  the by-name tree 

Hope this helps 🙂
