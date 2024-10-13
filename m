From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nginx
Date: Sun, 13 Oct 2024 14:29:01 +0000
Message-ID: <347946.c2409001575@nixpkgs.nixlore.dev>
In-Reply-To: <347946@nixpkgs.nixlore.dev>
References: <347946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347946#issuecomment-2409001575
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will be "busted" until #295608 is resolved.

Please also note that it's pkgsStatic we're talking about here which is not maintained on the same level as the regular old shared glibc `pkgs`. Fixes for pkgsStatic are unlikely to be prioritised or given much attention.

By far the easiest method to fix this is to stop using pkgsStatic.
