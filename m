From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Mon, 07 Jul 2025 11:55:59 +0000
Message-ID: <411958.c3044701419@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3044701419
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can make a PR re-branding these hard errors to soft warnings if that's what we want.

No, not really. We already handle this better in `ext/age.nix` - we automatically mark this as broken when there is no hash for that version available, yet. This one doesn't have a hash for v17, yet - and still doesn't break the update script.
