From: "kranurag7" <kranurag7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-gadget: 0.30.0 -> 0.31.0
Date: Wed, 07 Aug 2024 08:53:46 +0000
Message-ID: <332837.r2223467550@nixpkgs.nixlore.dev>
In-Reply-To: <332837@nixpkgs.nixlore.dev>
References: <332837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332837#pullrequestreview-2223467550
X-GitHub-Login: kranurag7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```bash
$ nix-build -A kubectl-gadget https://github.com/r-ryantm/nixpkgs/archive/4dbec93707bd859a52bc71808c6202bf0ebed223.tar.gz
# truncated output
$ /nix/store/fqkmn0s0jf478yv4sacqnixn9kmjch80-kubectl-gadget-0.31.0/bin/kubectl-gadget version
Client version: v0.31.0
Error: searching for running Inspektor Gadget instances: Get "http://localhost:8080/apis/apps/v1/daemonsets?fieldSelector=metadata.name%3Dgadget&labelSelector=k8s-app%3Dgadget": dial tcp 127.0.0.1:8080: connect: connection refused
```

LGTM

Reviewed-by: kranurag7 <kranurag7@users.noreply.github.com>
