From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: enable hairpinning in flannel config
Date: Tue, 15 Jul 2025 11:15:38 +0000
Message-ID: <424585.c3073200831@nixpkgs.nixlore.dev>
In-Reply-To: <424585@nixpkgs.nixlore.dev>
References: <424585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424585#issuecomment-3073200831
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't the kubelet need configuration as well though?

It's already enabled in: https://github.com/NixOS/nixpkgs/blob/9c492c323374a22963102ceb570dff269c01c2ae/nixos/modules/services/cluster/kubernetes/kubelet.nix#L67
