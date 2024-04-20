From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homepage-dashboard: 0.8.11 -> 0.8.12
Date: Sat, 20 Apr 2024 12:47:30 +0000
Message-ID: <304750.c2067663318@nixpkgs.nixlore.dev>
In-Reply-To: <304750@nixpkgs.nixlore.dev>
References: <304750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304750#issuecomment-2067663318
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure, but they look unrelated to `homepage-dashboard` and more an issue with the runners themselves?
> 
> ```
> error: a 'x86_64-linux' with features {} is required to build '/nix/store/ns88p9qnbhh9vbcpdhrsd7raiam9svlm-append-initrd-secrets.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}
> ```

It's very confusing, it started to pop out a bit everywhere, I don't know what to do about them...
