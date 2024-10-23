From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus: Creating new containers/vms blocked by apparmor
Date: Wed, 23 Oct 2024 13:19:50 +0000
Message-ID: <350012.c2432149693@nixpkgs.nixlore.dev>
In-Reply-To: <350012@nixpkgs.nixlore.dev>
References: <350012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350012#issuecomment-2432149693
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the apparmor profile he suggested to fix this particular issue.

```
/nix/storage/*/lib/*so* mr,
```
