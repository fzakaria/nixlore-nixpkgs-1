From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module improvement: gitlab-runner settings for individual runners
Date: Mon, 23 Mar 2026 22:03:10 +0000
Message-ID: <326256.c4114010411@nixpkgs.nixlore.dev>
In-Reply-To: <326256@nixpkgs.nixlore.dev>
References: <326256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326256#issuecomment-4114010411
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know and I use it for several runners - the `registrationConfig` option can be used to set all options on different runners. You can look at the VM test and the example: https://nixos.org/manual/nixos/unstable/#module-services-gitlab-runner

In production here: https://github.com/sdsc-ordes/cloud-infra-public/blob/main/components/vm-gitlab-runner/system/nixos/runner.nix

p.s: the production changes should once be upstreamed cause there are some mishaps in the examples still (minor flaws)
