From: "natsukagami" <natsukagami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-phoenix: init at 2.0.101321
Date: Fri, 11 Dec 2026 17:24:56 +0000
Message-ID: <600743.c7628788375@nixpkgs.nixlore.dev>
In-Reply-To: <600743@nixpkgs.nixlore.dev>
References: <600743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600743#issuecomment-7628788375
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting mismatched hashes:
```
error: Cannot build '/nix/store/86r9vwih8isvnhh5klwcj3ng79sqdkf2-discord-phoenix-payload-2.0.101441.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7sf707zak7xi8444763pw72sibaw7n8w-discord-phoenix-payload-2.0.101441
       Last 3 log lines:
       > error: ca hash mismatch importing path '/nix/store/3mrz8srs58xmzybxq0gwi8m25rfg8zh3-discord-phoenix-canary-2.0.101441-x86_64-linux.distro';
       >          specified: sha256:1r73mjvgixkzr0r4p8fmfv3rcdz7vgl0dhqjv230wkn7izzd1wim
       >          got:       sha256:0fb9ddl20jhx0i8bfr8v5h2g9jjdsdrg8liyq7k0cad3faz760a1
```
```
error: Cannot build '/nix/store/0bjyw402nzc12nysl02s3jyfb404k61v-discord-phoenix-payload-2.0.101321.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/p7qnpzxlkahp6nxqqh9hx21a9n65yy4p-discord-phoenix-payload-2.0.101321
       Last 3 log lines:
       > error: ca hash mismatch importing path '/nix/store/a0nn13ix2kg4p2jw1d68gzy7dra1b61g-discord-phoenix-stable-2.0.101321-x86_64-linux.distro';
       >          specified: sha256:0xw52b33izmmpgc2ghk5wnj9lmrd1hy36xdp05pl47xx66bcgjsh
       >          got:       sha256:1758wawdsnazwc2qajpqhs6mbxa700k3ax1v1vx1bczlqmyka594
```
Building from NixOS unstable x86_64
