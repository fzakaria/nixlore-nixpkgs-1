From: "eskytthe" <eskytthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] kube-state-metrics: init at 2.12.0
Date: Thu, 30 May 2024 21:23:22 +0000
Message-ID: <315345.r2089398113@nixpkgs.nixlore.dev>
In-Reply-To: <315345@nixpkgs.nixlore.dev>
References: <315345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315345#pullrequestreview-2089398113
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Did a nixpkgs-review:

`nix-shell -p nixpkgs-review --run "nixpkgs-review pr 315345" `

Binary is running well:
```
[nix-shell:~/.cache/nixpkgs-review/pr-315345]$ results/kube-state-metrics/bin/kube-state-metrics --help
kube-state-metrics is a simple service that listens to the Kubernetes API server and generates metrics about the state of the objects.

Usage:
  kube-state-metrics [flags]
  kube-state-metrics [command]

...
```
Did get this error under review build - but think it is ok:

```
1 package built:
kube-state-metrics

error: build log of '/nix/store/r8wp66fp983zisqw8n77i2ddf0dqv3mj-kube-state-metrics-2.12.0.drv^*' is not available
```
Hope it is ok I do an review of this backport, even that I am the original maintainer of the package.

Reviewed-by: eskytthe <eskytthe@users.noreply.github.com>
