From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynitrokey: unpin cryptography, nitrokey-app2: 2.1.5 -> 2.2.2, fix qt somewhat
Date: Wed, 08 May 2024 07:47:40 +0000
Message-ID: <304110.r2044909695@nixpkgs.nixlore.dev>
In-Reply-To: <304110@nixpkgs.nixlore.dev>
References: <304110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304110#pullrequestreview-2044909695
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 304110` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- nitrokey-app2
- nitrokey-app2.dist
- pynitrokey
- pynitrokey.dist

I confirm the error I reported above appears only when executing nitropy from within the nixpkgs-review shell. When running the store path directly in another shell, everything seems to work correctly.
```console
$ /nix/store/r8w82sdlhldlwvwqvv1fk03fk8q8b0vk-python3.11-pynitrokey-0.4.47/bin/nitropy list
Command line tool to interact with Nitrokey devices 0.4.47
:: 'Nitrokey FIDO2' keys
:: 'Nitrokey Start' keys:
:: 'Nitrokey 3' keys
/dev/hidraw3: Nitrokey 3 XXXX
:: 'Nitrokey Passkey' keys
```

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
