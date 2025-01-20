From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PACKAGENAME: Modrinth
Date: Mon, 20 Jan 2025 00:32:22 +0000
Message-ID: <374889.c2601102885@nixpkgs.nixlore.dev>
In-Reply-To: <374889@nixpkgs.nixlore.dev>
References: <374889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374889#issuecomment-2601102885
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this may just be a case of an expensive build/linking step. I'll try to see if I can replicate this on a few machines, but in the meantime you can try using the [`nix-community.cachix.org` ](https://nix-community.cachix.org) substituter to grab binaries and avoid any rebuilds
