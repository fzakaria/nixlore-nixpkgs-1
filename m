From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpdocumentor: update and fix hash
Date: Sun, 12 Jan 2025 13:18:35 +0000
Message-ID: <372987.c2585731916@nixpkgs.nixlore.dev>
In-Reply-To: <372987@nixpkgs.nixlore.dev>
References: <372987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372987#issuecomment-2585731916
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I reckon we still have the problem :(

I just run phpdocumentor from local master and get different hash:
```
error: hash mismatch in fixed-output derivation '/nix/store/m3lfvsd61gwpgx2n9688jjin4qz4xs49-phpdocumentor-composer-repository-3.6.0.drv':
         specified: sha256-PVaa0o8daoqXs8l3bF/Fsmtx3bdpO2uXTnR4tx8cUC4=
            got:    sha256-j+/EV/PeGXBYXH4qa3lsMmOMWruSdqt5MtjfVjEfdmM=
```
