From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-settings: 1.0.0-alpha.1 -> 1.0.0-alpha.2
Date: Thu, 31 Oct 2024 17:54:08 +0000
Message-ID: <350936.c2450488259@nixpkgs.nixlore.dev>
In-Reply-To: <350936@nixpkgs.nixlore.dev>
References: <350936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350936#issuecomment-2450488259
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyabinary so with those changes I have this issue:

```bash
aaronh@pop-os:~/Projects/NixOS/nixpkgs$ nix-build -A cosmic-settings
error: derivation name missing
```
