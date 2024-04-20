From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 4.9.3 -> 5.0.1
Date: Sat, 20 Apr 2024 04:35:48 +0000
Message-ID: <301553.c2067548846@nixpkgs.nixlore.dev>
In-Reply-To: <301553@nixpkgs.nixlore.dev>
References: <301553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301553#issuecomment-2067548846
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke darwin support.
```
error: Package ‘conmon-2.1.10’ in /nix/store/wmcbdvplkli110vmdn1ci96n8zmzh7yn-source/pkgs/applications/virtualization/conmon/default.nix:45 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-apple-darwin"
```
