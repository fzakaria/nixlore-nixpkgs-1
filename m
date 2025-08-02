From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-builder: optimize - reduce execve calls when sourcing
Date: Sat, 02 Aug 2025 14:14:11 +0000
Message-ID: <417132.c3146532660@nixpkgs.nixlore.dev>
In-Reply-To: <417132@nixpkgs.nixlore.dev>
References: <417132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417132#issuecomment-3146532660
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot NIX_DEBUG can have a higher value set and thought it wasn't working. Indeed the failure hook seems to be triggered in dumpVars at `export 2>/dev/null > "$NIX_BUILD_TOP/env-vars"`. 

> This is a regression in behavior where this was previously suppressed. 

I don't understand what you mean by this.
