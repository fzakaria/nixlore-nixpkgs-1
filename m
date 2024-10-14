From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amazon-image: Support UEFI boot on x86
Date: Mon, 14 Oct 2024 07:38:11 +0000
Message-ID: <343939.c2410296141@nixpkgs.nixlore.dev>
In-Reply-To: <343939@nixpkgs.nixlore.dev>
References: <343939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343939#issuecomment-2410296141
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build nixos/release.nix -A manual.x86_64-linux
```

works fine for me. Not sure what is up with ofborg
