From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: inherit {base,extra}Modules
Date: Fri, 18 Oct 2024 14:36:49 +0000
Message-ID: <349163.c2422629840@nixpkgs.nixlore.dev>
In-Reply-To: <349163@nixpkgs.nixlore.dev>
References: <349163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349163#issuecomment-2422629840
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for opening this PR, and I'm glad we aligned on this.

`extraModules` is somewhat of a mystery to me too; all I know is it defaults to `getEnv "NIXOS_EXTRA_MODULE_PATH"` which is very ad hoc and something I kind of wish didn't exist but also didn't seem to do much harm.
This makes me consider that we should perhaps just deprecate and remove it.
