From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: warn about misinterpreted *Array variables
Date: Sun, 18 Aug 2024 10:32:33 +0000
Message-ID: <335110.c2295212194@nixpkgs.nixlore.dev>
In-Reply-To: <335110@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110#issuecomment-2295212194
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  [`pkgs/by-name/op/open62541/package.nix`](https://github.com/NixOS/nixpkgs/blob/5c82cc835ae9d7d7aed8e338d577c3241e60cdcd/pkgs/by-name/op/open62541/package.nix#L114)

This is a false-positive. `checkFlagsArray` is used in bash code here, so that's fine. There are probably a lot more of those in the list.
