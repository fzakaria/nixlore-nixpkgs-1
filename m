From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: guide for using `let in` vs `rec` vs `finalAttrs`
Date: Sat, 31 May 2025 16:28:31 +0000
Message-ID: <315337.c2925407299@nixpkgs.nixlore.dev>
In-Reply-To: <315337@nixpkgs.nixlore.dev>
References: <315337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2925407299
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* I am new-ish to nix packages.
* `rec` is less verbose than the latter and seems somewhat easy to understand, but maybe due to anchor bias.
* i kinda don't understand implications of `(finalAttrs: { ... })` thing.

Also,
* when trying to create a package, i was bitten by the silent hash mismatch thing mentioned by @oxalica in https://github.com/NixOS/nixpkgs/issues/310373 in `fetchTarball` even without overrides.
    mentioned at https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138982188 by @ getchoo

now, which one should i use when creating a yarn / node package?

* example of `rec { ... }`: https://github.com/NixOS/nixpkgs/blob/942c4a2eebc49d17eefbfab3363487bfcd3be9bc/pkgs/by-name/ku/kuro/package.nix#L16-L18
* example of `(finalAttrs: { ... })` https://github.com/NixOS/nixpkgs/blob/d313d94049160c64296f8e92162a4242cdd05b1a/doc/languages-frameworks/javascript.section.md?plain=1#L592-L594
