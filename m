From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Bug] Custom tree-sitter grammars broken
Date: Fri, 22 Nov 2024 12:54:18 +0000
Message-ID: <356274.c2493701035@nixpkgs.nixlore.dev>
In-Reply-To: <356274@nixpkgs.nixlore.dev>
References: <356274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356274#issuecomment-2493701035
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just do 
```patch
-inputs.neorg-overlay.url = "github:nvim-neorg/nixpkgs-neorg-overlay";
+inputs.neorg-overlay.url = "github:nvim-neorg/nixpkgs-neorg-overlay?ref=pull/11/head";
```
in your flake.nix
