From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-whatfeatures: 0.9.10 -> 0.9.11
Date: Wed, 01 May 2024 22:14:50 +0000
Message-ID: <308183.r2034549636@nixpkgs.nixlore.dev>
In-Reply-To: <308183@nixpkgs.nixlore.dev>
References: <308183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308183#pullrequestreview-2034549636
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran a basic test of this change on my local NixOS system

```bash
uname -a
```
```
Linux berrio 6.1.72 #1-NixOS SMP PREEMPT_DYNAMIC Wed Jan 10 16:10:37 UTC 2024 x86_64 GNU/Linux
```

that is on `nixos-23.11`

```bash
sudo nix-channel --list
```
```
home-manager https://github.com/nix-community/home-manager/archive/release-23.11.tar.gz
nixos https://nixos.org/channels/nixos-23.11
```

I ran the test commands from a [small rust project of mine][0]. The result is shown below.

![verify-cargo-whatfeatures-0 9 11](https://github.com/NixOS/nixpkgs/assets/7118777/3e94e9c4-0437-48c9-8ab7-89902a7d7501)

I hope this helps verify that the package upgrade works and is fit for merging.

Forgive me if I am not following review conventions -- I read the relevant contributing guidelines, but I haven't reviewed a `nixpkgs` pull request in the past. Anyone is welcome to let me know if they have recommendations on how I should go about reviewing in the future.

[0]: https://codeberg.org/benjaminedwardwebb/linux-capabilities-experiments

Reviewed-by: benjaminedwardwebb <benjaminedwardwebb@users.noreply.github.com>
