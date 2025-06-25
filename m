From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Package request] gemini-cli
Date: Wed, 25 Jun 2025 17:14:53 +0000
Message-ID: <419897.c3005554844@nixpkgs.nixlore.dev>
In-Reply-To: <419897@nixpkgs.nixlore.dev>
References: <419897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419897#issuecomment-3005554844
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested a `node2nix` install of the package and it works for me. You can try it directly (if you trust me) with

```shell
nix shell --no-write-lock-file github:KenMacD/etc-nixos#"@google/gemini-cli" -c gemini
```

or see the commit (https://github.com/KenMacD/etc-nixos/commit/5f11ba8ed252b89ca9a8a84b312dd08827b3450b) for an example of how to add to your own config until it's packaged here.
