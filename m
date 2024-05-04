From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] webcord{,-vencord}: move to pkgs/by-name, format with nixfmt, fixes for update scripts
Date: Sat, 04 May 2024 16:30:55 +0000
Message-ID: <308993.c2094290303@nixpkgs.nixlore.dev>
In-Reply-To: <308993@nixpkgs.nixlore.dev>
References: <308993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308993#issuecomment-2094290303
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

r-ryantm checks to see if it builds in the first place. So if the new electron version isn't present, if I understand correctly, it just won't make the PR (which is fine, IMO, since it will catch it as soon as the new electron is added)

and re: the by-name thing, this is in compliance with the guidelines here: https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults

and yes the new formatter is being used, there's even a code path for CI to check certain paths and enforce using the new formatter.
