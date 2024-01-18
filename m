From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-spectre: build spectre_oxi
Date: Thu, 18 Jan 2024 15:20:33 +0000
Message-ID: <277567.c1898683598@nixpkgs.nixlore.dev>
In-Reply-To: <277567@nixpkgs.nixlore.dev>
References: <277567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277567#issuecomment-1898683598
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know how I can build it on darwin so I only build it on linux.

That's fine. Just mark the darwin build broken. 

One question I forgot to ask: is spectre_oxi mandatory now or it remains an optional feature you just want to use ? in which case it could be interesting to look at the closure size. (e.g. `nix path-info -Sh .#vimPlugins.nvim-spectre` before and after)
