From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.yazi: Duplicate yazi-25.5.28 derivations when enabling programs.yazi.enable in NixOS 25.05
Date: Mon, 09 Jun 2025 01:24:28 +0000
Message-ID: <415094.c2954410275@nixpkgs.nixlore.dev>
In-Reply-To: <415094@nixpkgs.nixlore.dev>
References: <415094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415094#issuecomment-2954410275
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't a bug... one (wrapped) depends on the other (unwrapped)

> 4\. Check the Nix store: `ls /nix/store/*yazi*`

Also that's not how to inspect the store, you need to look at one generation at a time.
