From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid-1.1.8 driver for 072F/9000 (ACS ACR38U) card reader only works in debian-latest distrobox container, but not in NixOS 24.05 host
Date: Sat, 02 Mar 2024 16:25:00 +0000
Message-ID: <290662.c1974843343@nixpkgs.nixlore.dev>
In-Reply-To: <290662@nixpkgs.nixlore.dev>
References: <290662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290662#issuecomment-1974843343
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the process that is spawned by "sudo systemctl start pcscd.service " and then self-terminates after 1 minute:

```
⋉ ps -aux|grep pcsc
root       10900  0.2  0.0  26436  5376 ?        Ssl  17:21   0:00 /nix/store/zs3a9vbrrsngmvbdg8ysy0jby9279q96-pcsclite-with-polkit-2.0.1/bin/pcscd -f -x -c /nix/store/k5xnbpz6d52pri80s1jcfc0flplmwk9y-reader.conf
```
