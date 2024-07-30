From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-state-metrics: 2.12.0 -> 2.13.0
Date: Tue, 30 Jul 2024 09:15:04 +0000
Message-ID: <328558.r2207137231@nixpkgs.nixlore.dev>
In-Reply-To: <328558@nixpkgs.nixlore.dev>
References: <328558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328558#pullrequestreview-2207137231
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Did a nixpkg-review pr 328558
```
[nix-shell:~/.cache/nixpkgs-review/pr-328558]$ results/kube-state-metrics/bin/kube-state-metrics --help
kube-state-metrics is a simple service that listens to the Kubernetes API server and generates metrics about the state of the objects.

Usage:
  kube-state-metrics [flags]
  kube-state-metrics [command]
...
```
Looing good to me.

Reviewed-by: eskytthe <eskytthe@users.noreply.github.com>
