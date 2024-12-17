From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_6_12: Set kvm.enable_virt_at_load to false by default
Date: Tue, 17 Dec 2024 16:51:44 +0000
Message-ID: <364860.r2509491676@nixpkgs.nixlore.dev>
In-Reply-To: <364860@nixpkgs.nixlore.dev>
References: <364860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364860#pullrequestreview-2509491676
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems unnecessary when you can just set `kvm.enable_virt_at_load=0` if vbox is enabled. It's not to NixOS's benefit to deviate from upstream to handle a quite frankly niche scenario.
