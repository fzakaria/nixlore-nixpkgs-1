From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Cross-reference roles syntax doc & implementation
Date: Wed, 15 Jan 2025 12:21:46 +0000
Message-ID: <374035.c2592658117@nixpkgs.nixlore.dev>
In-Reply-To: <374035@nixpkgs.nixlore.dev>
References: <374035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374035#issuecomment-2592658117
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone of you knows more about this (non-blocking): This line of the AsciiDoc renderer looks like a wildcard for some roles: https://github.com/Zocker1999NET/nixpkgs/blob/3c20746f99537b0c8bf42ceef162fe73cdef7c77/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/asciidoc.py#L190

But I have not found if this is there to use AsciiDoc native roles (& where those are documented) or if there is some CSS file or so where those are handled. In case this is not native, I think referencing `docs/README.md` from there as well would be useful too.
