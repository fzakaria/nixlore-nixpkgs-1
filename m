From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-06-12
Date: Tue, 28 May 2024 06:07:06 +0000
Message-ID: <304141.c2134412711@nixpkgs.nixlore.dev>
In-Reply-To: <304141@nixpkgs.nixlore.dev>
References: <304141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304141#issuecomment-2134412711
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@EricWF Yes, that appears so. It is a symlink:
```
lrwxrwxrwx 1 root root 101 Jan  1  1970 /nix/store/r0xch7m9d9kx40b501xbqhxnycrh3w62-clang-wrapper-19.0.0-unstable-2024-05-26/resource-root/include -> /nix/store/ivrv22snibgapyj3x4f88zdbqpd99d4x-clang-19.0.0-unstable-2024-05-26-lib/lib/clang/19/include
```

But the directory the symlink points to doesn't exist but it is the directory you were referring to. All of our headers are actually in `/nix/store/lkwv21jayla68rijvyncn7ajlddxw4d1-clang-19.0.0-unstable-2024-05-26/lib/clang/19/include/`.
