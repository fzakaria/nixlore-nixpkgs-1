From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: add ldap3 dependency to fix ldap support
Date: Mon, 02 Dec 2024 11:48:19 +0000
Message-ID: <360617.c2511319863@nixpkgs.nixlore.dev>
In-Reply-To: <360617@nixpkgs.nixlore.dev>
References: <360617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360617#issuecomment-2511319863
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we have this using `optional-dependencies`, so it's configurable for users that want to use ldap? Or what do you think, @dotlambda ?
