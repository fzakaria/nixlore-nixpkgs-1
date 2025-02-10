From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Whitesur-icon-theme
Date: Mon, 10 Feb 2025 22:02:33 +0000
Message-ID: <380279.c2649343856@nixpkgs.nixlore.dev>
In-Reply-To: <380279@nixpkgs.nixlore.dev>
References: <380279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380279#issuecomment-2649343856
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Icy-Thought FOD moment, you need to set the hash to `""` every time you want to change something about the FOD. See https://nix.dev/manual/nix/2.24/language/advanced-attributes#adv-attr-outputHash:

> For fixed-output derivations ... the name of the output path only depends on the `outputHash*` and `name` attributes, while all other attributes are ignored for the purpose of computing the output path.
