From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper-bridge-manager: 0.12.1 -> 0.12.2
Date: Mon, 26 Aug 2024 19:01:19 +0000
Message-ID: <337532.c2310871271@nixpkgs.nixlore.dev>
In-Reply-To: <337532@nixpkgs.nixlore.dev>
References: <337532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337532#issuecomment-2310871271
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears to be working for me as expected on MacOS (ARM64) and NixOS (x86_64):

```
❯ nix run "github:nixos/nixpkgs/524c8b764eb659006e3982eabfc969328bd24a42#beeper-bridge-manager" -- --version
bbctl version v0.12.2+dev.unknown
```
