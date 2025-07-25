From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqt6-sip: 13.8.0 -> 13.10.2
Date: Fri, 25 Jul 2025 14:10:54 +0000
Message-ID: <424421.c3117963695@nixpkgs.nixlore.dev>
In-Reply-To: <424421@nixpkgs.nixlore.dev>
References: <424421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424421#issuecomment-3117963695
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's your calibre failure log? Both building on this branch and after merge works here :s

```
nix build github:nixos/nixpkgs/pull/424421/head#calibre
nix build github:nixos/nixpkgs/pull/424421/merge#calibre
```

```
nix build github:nixos/nixpkgs/pull/424421/merge#{f3d,exhibit,f3d_egl,unbook,calibre,python312Packages.qscintilla-qt6}
```

Can't reproduce failures from the table, did you OOM during your review run?
