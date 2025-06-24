From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Tue, 24 Jun 2025 18:41:45 +0000
Message-ID: <417630.c3001513825@nixpkgs.nixlore.dev>
In-Reply-To: <417630@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#issuecomment-3001513825
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the hash of the patches are wrong:

```
copying path '/nix/store/m47hz3hp7clyrivylfnalmchdrcl8am3-mockito-bom-4.11.0.pom' from 'https://cache.nixos.org'...
error: hash mismatch in fixed-output derivation '/nix/store/mv3cj2ppgjvnvdwd24x1dc79snkij4km-1a11940d089a8d70d6e298660c6f5db638cc8d00.patch.drv':
error: hash mismatch in fixed-output derivation '/nix/store/nqjlra15vwbmqvb5nhky1zcx8fxcnlcj-24be5eeec893df5261100913c4e51ca0bd100689.patch.drv':
         specified: sha256-9FYSZIW24esdkHDg4L0D1s+6aErISyG+/TjRmseZzmU=
            got:    sha256-tj7fNOqKLPvgTYKCRIJlGg1OGyGOmmx0Pj4H8oDPVdU=
error: hash mismatch in fixed-output derivation '/nix/store/0j5b5s5s27x5qhw4xlj90q5v3bpyzk8v-3260d8622a9cf6197d6ab5d9440087dcaac3fbb9.patch.drv':
         specified: sha256-lINtWlNCX/EtfWhC83T5pSGo5ewlBwjz5mnZb74tPPs=
            got:    sha256-0zUmg+smxQLZm9wWu3JL1pIXQJcQ1uyQ433C1pDLatQ=
error: hash mismatch in fixed-output derivation '/nix/store/l1336gxbpmqpfz8kzldd6g378liqzlvn-2cb1d86c59f210ce32211395570e8dccf138df16.patch.drv':
         specified: sha256-aPmS37Hzmce9XNsIA02vw8abhmy0cPOx/vqHeOCn8/Q=
            got:    sha256-wswvXJujyPpbvXvL2SOFC4zZLnfskYFdHvzry66vukQ=
```
