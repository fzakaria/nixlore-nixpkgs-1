From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider renaming `backblaze-b2`'s executable to `b2`
Date: Fri, 05 Jan 2024 11:48:46 +0000
Message-ID: <278098.c1878544163@nixpkgs.nixlore.dev>
In-Reply-To: <278098@nixpkgs.nixlore.dev>
References: <278098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278098#issuecomment-1878544163
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @teto

It was named `backblaze-b2` since the initial derivation version to not clash with boost’s b2, see https://github.com/NixOS/nixpkgs/pull/13716#issuecomment-192974083. It is also still true that many other distros call it `backblaze-b2` as well. The best course of action would be if you create an alias for yourself.
