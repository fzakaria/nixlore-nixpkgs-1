From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tts
Date: Wed, 25 Oct 2023 18:18:20 +0000
Message-ID: <263362.c1779812599@nixpkgs.nixlore.dev>
In-Reply-To: <263362@nixpkgs.nixlore.dev>
References: <263362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263362#issuecomment-1779812599
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I'm not seeing any build wandb failures on either x86_64-linux nor aarch64-darwin as of 0e18a0a0b4092f3f52bacfca3c0db8f7c66702d2:
```
❯ nix-build -A python3Packages.wandb
/nix/store/daz6x90y9x0bigy365pg8g0kg2pi7ilm-python3.11-wandb-0.15.11

❯ git log -1
commit 0e18a0a0b4092f3f52bacfca3c0db8f7c66702d2 (HEAD -> master, upstream/master, upstream/HEAD)
```
