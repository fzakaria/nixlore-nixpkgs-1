From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanchego: focus updateScript on stable releases
Date: Thu, 22 May 2025 04:35:37 +0000
Message-ID: <403815.c2899869977@nixpkgs.nixlore.dev>
In-Reply-To: <403815@nixpkgs.nixlore.dev>
References: <403815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403815#issuecomment-2899869977
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was just one of the packages I noticed while browsing ZHF. If the maintainer is not interested, I'm happy to close this PR.

```console
> hydra-check avalanchego
Build Status for nixpkgs.avalanchego.x86_64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.avalanchego.x86_64-linux
✖ (Failed)  avalanchego-1.12.1  2025-05-16  https://hydra.nixos.org/build/297125305
✖ (Failed)  avalanchego-1.12.1  2025-05-06  https://hydra.nixos.org/build/296130359
✖ (Failed)  avalanchego-1.12.1  2025-04-24  https://hydra.nixos.org/build/294959089
✖ (Failed)  avalanchego-1.12.1  2025-03-23  https://hydra.nixos.org/build/292983630
✖ (Failed)  avalanchego-1.12.1  2025-03-13  https://hydra.nixos.org/build/292280955
✔           avalanchego-1.12.1  2025-02-22  https://hydra.nixos.org/build/290586060
✔           avalanchego-1.12.1  2025-02-07  https://hydra.nixos.org/build/287828502
✔           avalanchego-1.12.1  2025-01-19  https://hydra.nixos.org/build/285900196
✔           avalanchego-1.12.1  2025-01-07  https://hydra.nixos.org/build/284581650
✔           avalanchego-1.12.0  2024-12-25  https://hydra.nixos.org/build/282587765
```
