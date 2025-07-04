From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: ship the minimal ISO with networkmanager
Date: Fri, 04 Jul 2025 01:49:53 +0000
Message-ID: <421082.c3034171152@nixpkgs.nixlore.dev>
In-Reply-To: <421082@nixpkgs.nixlore.dev>
References: <421082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421082#issuecomment-3034171152
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the installer on x86_64-linux and could run nmtui and edit the precreated "Wired connection 1" from the unprivileged nixos user.

The login message looks like this.

![image](https://github.com/user-attachments/assets/b7ff26ce-8b6d-4877-ac7d-a2a4d6fca3f5)

i think this is ready for merge.

```
-r--r--r-- 2 root root 1689534464  1. Jan 1970  nixos-minimal-25.11pre56789.gfedcba-x86_64-linux.iso
```

1611.3 MB up from 1601.8 MB (+9.5 MB).
