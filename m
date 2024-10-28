From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Mon, 28 Oct 2024 02:31:36 +0000
Message-ID: <347222.c2440412716@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2440412716
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > i tried this `arunoruto.url = "github:arunoruto/flake";` `arunoruto.packages.${system}.zen-browser` but having some issue getting it to run
> 
> You can just run `nix build github:arunoruto/flake#zen-browser` and then `./result/bin/zen`, no need to import the whole flake to your config for testing.

thank you for reply, i just wanted it running on my local system for use more than testing. :-)

i did try building it just now and i get a similar error

```
osh-0.23.0$ ./result/bin/zen
Could not start dynamically linked executable: ./result/bin/zen
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

i get same error using the `zen` one in path from where i added the flake
```
[user@amd:~/zen]$ zen
Could not start dynamically linked executable: /run/current-system/sw/bin/zen
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```
