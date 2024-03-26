From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeFontsConf: add impureFontDirectories argument
Date: Tue, 26 Mar 2024 18:16:53 +0000
Message-ID: <270245.c2021165594@nixpkgs.nixlore.dev>
In-Reply-To: <270245@nixpkgs.nixlore.dev>
References: <270245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270245#issuecomment-2021165594
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto sorry, I didn't realise I should have patched the top level definition of `makeFontsConf`
https://github.com/NixOS/nixpkgs/blob/f6618fa3d5edda68a2a6fb0672806ba3b8799a62/pkgs/top-level/all-packages.nix#L20998
Normally you call `makeFontsConf` as a function.
