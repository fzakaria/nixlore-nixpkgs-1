From: "RapidPencil" <RapidPencil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VS Code 1.92.2 doesn't start in nix-shell
Date: Wed, 11 Sep 2024 09:36:16 +0000
Message-ID: <340553.c2343141999@nixpkgs.nixlore.dev>
In-Reply-To: <340553@nixpkgs.nixlore.dev>
References: <340553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340553#issuecomment-2343141999
X-GitHub-Login: RapidPencil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to happen to Ubuntu 24.04 users for multiple electron apps. 

This resolves it for me (but this is obviously not a proper fix):

```
sysctl -w kernel.apparmor_restrict_unprivileged_userns=0
```
