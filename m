From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doppler: fix build failure with shell completion
Date: Wed, 10 Jul 2024 04:39:39 +0000
Message-ID: <326008.c2219536270@nixpkgs.nixlore.dev>
In-Reply-To: <326008@nixpkgs.nixlore.dev>
References: <326008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326008#issuecomment-2219536270
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same builder error as ofborg on aarch64 but on x86_64:

```
Unable to create config directory /build/tmp.NDEvKOalOj/.doppler
Unable to create config directory /build/tmp.NDEvKOalOj/.doppler
Doppler Error: mkdir /build/tmp.NDEvKOalOj/.doppler: file exists
Doppler Error: mkdir /build/tmp.NDEvKOalOj/.doppler: file exists
installShellCompletion: error: installed shell completion file `/nix/store/fvh2c26zkfxrbx366hrd1mj6qbk63myq-doppler-3.69.0/share/bash-completion/completions/doppler.bash' does not exist or has zero size
```
