From: "tahlonbrahic" <tahlonbrahic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot `run-nixos-vm`: "version `GLIBC_2.38` not found".
Date: Tue, 03 Jun 2025 19:24:30 +0000
Message-ID: <281326.c2936846244@nixpkgs.nixlore.dev>
In-Reply-To: <281326@nixpkgs.nixlore.dev>
References: <281326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281326#issuecomment-2936846244
X-GitHub-Login: tahlonbrahic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug has recently affected me with the following:
`/nix/store/46fqv09wg9z7qvavf917263v8sbq9xk3-qemu-host-cpu-only-8.2.4/bin/qemu-kvm: symbol lookup error: /nix/store/pp3p58f2xp8h3jf0qiwagkpazhmg5xr4-pipewire-1.2.7-jack/lib/libjack.so.0: undefined symbol: pw_log_topic_register`

It works when running
`set LD_LIBRARY_PATH= ''`
like @nfroger mentioned above.

I've researched this a bit and I am not sure where it is coming from...
