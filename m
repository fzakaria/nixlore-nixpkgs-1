From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Sun, 20 Jul 2025 01:16:10 +0000
Message-ID: <420888.c3092675115@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3092675115
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For testing purposes: you can use my flake input for easy testing on your system which makes 1 commit to integrate this m1n1.

```nix
inputs.nixos-apple-silicon.url = "github:normalcea/nixos-apple-silicon/use-m1n1";
```
