From: "Preisschild" <Preisschild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubecolor: add shell completion support
Date: Wed, 18 Sep 2024 13:48:13 +0000
Message-ID: <342805.c2358524928@nixpkgs.nixlore.dev>
In-Reply-To: <342805@nixpkgs.nixlore.dev>
References: <342805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342805#issuecomment-2358524928
X-GitHub-Login: Preisschild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building on my machine with nixpkgs-review fails with 

```
> installShellCompletion: installed shell completion file `/nix/store/dy2vnw93wdcpi6qhc9cha2l33bf9385h-kubecolor-0.4.0/share/bash-completion/completions/kubecolor.bash' does not exist or has zero size`
```

Does anyone have an idea?
