From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Tue, 29 Oct 2024 21:13:03 +0000
Message-ID: <308097.c2445341280@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2445341280
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

😓 Apologizes for the lengthy delay in my tests! I've been doing a ton of code clean up on my repo; so I now I can properly give this a test.

This is where my system is at currently (hadn't updated my flake.lock since my [last commit](https://github.com/NovaViper/NixConfig/blob/84712b108e3b4ca0b8f58ba05b11106252a03496/flake.lock)).
```
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.11-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20241017.8bddc04`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.3`
 - nixpkgs: `/nix/store/vjm0qmc6vkwgqzzymvsh7vd0ljjkifw2-92wy1qjs49l4cjqkswjbkrb2vabfkczn-source`
```
Edit: completely forgot to include what version of Nvidia drivers I have:
```
NVIDIA-SMI 560.35.03
Driver Version: 560.35.03
CUDA Version: 12.6 `
```

And SteamVR crashes on me the moment the headset tries to connect to ALVR 😰
