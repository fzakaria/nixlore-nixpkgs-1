From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 23.3.5 -> 24.0.1
Date: Thu, 15 Feb 2024 15:40:35 +0000
Message-ID: <289051.r1883133994@nixpkgs.nixlore.dev>
In-Reply-To: <289051@nixpkgs.nixlore.dev>
References: <289051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289051#pullrequestreview-1883133994
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM

I cherry-picked it over nixpkgs-unstable where it build without issues:
```console
╰─λ nix build --no-link --print-out-paths .#mesa .#pkgsi686Linux.mesa
/nix/store/mh412wkav95jfklpzxqqr2v4arjdg61c-mesa-24.0.1
/nix/store/47sgns2slypdh4nxk3xxabpyflg8xyyk-mesa-24.0.1
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
