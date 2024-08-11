From: "wsxiaoys" <wsxiaoys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tabby (ai coding assistant) segmentation fault
Date: Sun, 11 Aug 2024 20:23:54 +0000
Message-ID: <333538.c2282878545@nixpkgs.nixlore.dev>
In-Reply-To: <333538@nixpkgs.nixlore.dev>
References: <333538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333538#issuecomment-2282878545
X-GitHub-Login: wsxiaoys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just notice this issue - I would recommend only incorp Tabby's own rust binary building process in Nix - and reply on llama.cpp's Nix distribution directly, instead of building it as part of tabby
