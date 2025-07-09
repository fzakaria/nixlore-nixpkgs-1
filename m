From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.hiPrio` gets erased after calling `override` or `overrideAttrs`
Date: Wed, 09 Jul 2025 04:27:40 +0000
Message-ID: <323624.c3051073044@nixpkgs.nixlore.dev>
In-Reply-To: <323624@nixpkgs.nixlore.dev>
References: <323624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323624#issuecomment-3051073044
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant in the narrow case of setting priorities, i might agree with your take. But this impacts all meta attrs specified with `addMetaAttrs`.

I still think it is very surprising, in all cases, that invoking an override will reset fields that were not specified in the override.
