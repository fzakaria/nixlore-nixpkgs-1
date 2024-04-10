From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: 0.129.2 -> 0.130.6
Date: Wed, 10 Apr 2024 22:56:13 +0000
Message-ID: <303233.c2048565963@nixpkgs.nixlore.dev>
In-Reply-To: <303233@nixpkgs.nixlore.dev>
References: <303233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303233#issuecomment-2048565963
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` fail on `darwin` when using the nix-community darwin builder:
```
sandbox-exec: pattern serialization length 71524 exceeds maximum (65535)
```

Could someone owning a mac check if this new version builds fine please ?
