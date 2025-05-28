From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.mapping: 1.4.2 -> 1.4.3
Date: Wed, 28 May 2025 00:12:27 +0000
Message-ID: <406300.c2914487832@nixpkgs.nixlore.dev>
In-Reply-To: <406300@nixpkgs.nixlore.dev>
References: <406300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406300#issuecomment-2914487832
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with octave, but this package seems to only be a zip with some propagations
```
$ fd --no-ignore --hidden -L . result*/ --type f
results/octavePackages.mapping-x86_64-linux/mapping-1.4.3-x86_64-pc-linux-gnu-api-v60.tar.gz
results/octavePackages.mapping-x86_64-linux/nix-support/propagated-build-inputs
results/octavePackages.mapping-x86_64-linux/nix-support/required-octave-packages
```

Is this expected?
