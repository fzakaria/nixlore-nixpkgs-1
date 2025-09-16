From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox breaks with kernel 6.12
Date: Tue, 16 Sep 2025 18:12:07 +0000
Message-ID: <363887.c3299836356@nixpkgs.nixlore.dev>
In-Reply-To: <363887@nixpkgs.nixlore.dev>
References: <363887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363887#issuecomment-3299836356
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nope, that's the fix.
> 
> > This seems unnecessary when you can just set `kvm.enable_virt_at_load=0` if vbox is enabled. It's not to NixOS's benefit to deviate from upstream to handle a quite frankly niche scenario.
> 
> _Originally posted by [@eclairevoyant](https://github.com/eclairevoyant) in [#364860 (review)](https://github.com/NixOS/nixpkgs/pull/364860#pullrequestreview-2509491676)_

Then, should this be added to the module? The solution definitely can't be that people have to find this closed issue when things don't work by default.
