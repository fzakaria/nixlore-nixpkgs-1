From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fprintd
Date: Mon, 12 Aug 2024 14:10:36 +0000
Message-ID: <333946.c2284095676@nixpkgs.nixlore.dev>
In-Reply-To: <333946@nixpkgs.nixlore.dev>
References: <333946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333946#issuecomment-2284095676
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know not possible without patching out that test or skipping full test suite:
https://github.com/mesonbuild/meson/issues/6999
But considering how frequent these are it may be a time for patching it out.

PR:
#334172
