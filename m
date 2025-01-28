From: "stupidcomputer" <stupidcomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KOReader segmentation fault
Date: Tue, 28 Jan 2025 02:27:22 +0000
Message-ID: <316621.c2617634618@nixpkgs.nixlore.dev>
In-Reply-To: <316621@nixpkgs.nixlore.dev>
References: <316621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316621#issuecomment-2617634618
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey y'all. Just adding my report that KOReader continues to be broken on NixOS 24.11. 

```
arist:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.67, NixOS, 24.11 (Vicuna), 24.11.20241225.4005c3f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/smgkshm3r00a4rl7gw5ymgfqsd2k573l-source`
```

If I get the time later this week I'll look at debugging the build.
