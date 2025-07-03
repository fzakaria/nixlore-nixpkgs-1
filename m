From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.hiPrio` gets erased after calling `override` or `overrideAttrs`
Date: Thu, 03 Jul 2025 14:37:59 +0000
Message-ID: <323624.c3032517168@nixpkgs.nixlore.dev>
In-Reply-To: <323624@nixpkgs.nixlore.dev>
References: <323624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323624#issuecomment-3032517168
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, that's an easy workaround to apply, _if you know what the problem is_.

I don't consider it a workaround, as conceptually it doesn't make as much sense to put the hiPrio before overriding? Because what you want to be hiPrio'd is the overriden package, not the original package.
