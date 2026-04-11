From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: knightos-scas on darwin due to missing reference to strcasecmp
Date: Sat, 11 Apr 2026 02:16:45 +0000
Message-ID: <305818.c4227826713@nixpkgs.nixlore.dev>
In-Reply-To: <305818@nixpkgs.nixlore.dev>
References: <305818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305818#issuecomment-4227826713
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra is fine

```
$ nix run nixpkgs#hydra-check -- knightos-scas
Build Status for knightos-scas.aarch64-darwin on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/knightos-scas.aarch64-darwin
✔           scas-0.5.5  2026-03-21  https://hydra.nixos.org/build/324515471
✔           scas-0.5.5  2026-02-24  https://hydra.nixos.org/build/322336612
✔           scas-0.5.5  2026-01-23  https://hydra.nixos.org/build/319950094
✔           scas-0.5.5  2025-12-31  https://hydra.nixos.org/build/318041105
✔           scas-0.5.5  2025-11-23  https://hydra.nixos.org/build/314378782
✔           scas-0.5.5  2025-11-14  https://hydra.nixos.org/build/313368551
✔           scas-0.5.5  2025-10-22  https://hydra.nixos.org/build/310591826
✖ (Failed)  scas-0.5.5  2025-10-07  https://hydra.nixos.org/build/309024182
✔           scas-0.5.5  2025-09-11  https://hydra.nixos.org/build/307136993
✔           scas-0.5.5  2025-08-23  https://hydra.nixos.org/build/305799619
```
