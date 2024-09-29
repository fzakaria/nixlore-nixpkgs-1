From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xen: nuke, move to by-name.
Date: Sun, 29 Sep 2024 00:11:29 +0000
Message-ID: <345192.c2381031759@nixpkgs.nixlore.dev>
In-Reply-To: <345192@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192#issuecomment-2381031759
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes:

    For each package directory, pkgs.lib.isDerivation pkgs.${name} must be true.
