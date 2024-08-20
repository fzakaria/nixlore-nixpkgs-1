From: "NfNitLoop" <NfNitLoop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin shows `install: skipping file '/dev/fd/63', as it was replaced while being copied` when building derivations
Date: Tue, 20 Aug 2024 02:29:09 +0000
Message-ID: <335016.c2297846820@nixpkgs.nixlore.dev>
In-Reply-To: <335016@nixpkgs.nixlore.dev>
References: <335016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335016#issuecomment-2297846820
X-GitHub-Login: NfNitLoop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New user here, seeing this on the first commands I run with nix-shell.
```
> nix-shell -p cowsay --run "cowsay moo"
install: skipping file '/dev/fd/63', as it was replaced while being copied
 _____
< moo >
 -----
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||
```
