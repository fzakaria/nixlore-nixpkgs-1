From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: unpin apple-sdk_11
Date: Fri, 03 Jan 2025 06:36:11 +0000
Message-ID: <370445.c2568753649@nixpkgs.nixlore.dev>
In-Reply-To: <370445@nixpkgs.nixlore.dev>
References: <370445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370445#issuecomment-2568753649
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you remove these two files:
```
pkgs/development/python-modules/watchdog/default.nix
pkgs/development/compilers/go/1.23.nix
```
you'll be down to:
```json
{
  "darwin": 356,
  "linux": 1
}
```
rebuilds.
