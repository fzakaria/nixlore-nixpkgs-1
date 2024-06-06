From: "kranurag7" <kranurag7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-gadget: 0.28.1 -> 0.29.0
Date: Thu, 06 Jun 2024 00:52:39 +0000
Message-ID: <317096.r2100543525@nixpkgs.nixlore.dev>
In-Reply-To: <317096@nixpkgs.nixlore.dev>
References: <317096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317096#pullrequestreview-2100543525
X-GitHub-Login: kranurag7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```bash
[root@nixos:~]# /nix/store/ypdd2msy1c97b26g8lkfj8ri4rybrrvy-kubectl-gadget-0.29.0/bin/kubectl-gadget version
Client version: v0.29.0
Error: searching for running Inspektor Gadget instances: Get "http://localhost:8080/apis/apps/v1/daemonsets?fieldSelector=metadata.name%3Dgadget&labelSelector=k8s-app%3Dgadget": dial tcp [::1]:8080: connect: connection refused
```

Reviewed-by: kranurag7 <kranurag7@users.noreply.github.com>
