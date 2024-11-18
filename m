From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_19: 19.1.1 -> 19.1.3
Date: Mon, 18 Nov 2024 08:58:41 +0000
Message-ID: <352781.c2482326930@nixpkgs.nixlore.dev>
In-Reply-To: <352781@nixpkgs.nixlore.dev>
References: <352781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352781#issuecomment-2482326930
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need:

```
yuyuko:~/Developer/nixpkgs  (empty) (no description set)
❭ nix eval nixpkgs/nixos-24.11#llvmPackages_19.llvm.version
"19.1.3"
```

It already landed in the previous `staging-next` cycle, I believe.
