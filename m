From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] Virtualbox: 7.0.22 -> 7.1.4 (Qt6 support)
Date: Sat, 28 Dec 2024 18:33:20 +0000
Message-ID: <368266.c2564398323@nixpkgs.nixlore.dev>
In-Reply-To: <368266@nixpkgs.nixlore.dev>
References: <368266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368266#issuecomment-2564398323
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It breaks virtualboxKvm, but I guess we [don't care](https://github.com/NixOS/nixpkgs/pull/351261#issuecomment-2441332445)?

virtualbox-kvm's developers have released a 7.1-compatible patchset recently so backporting https://github.com/NixOS/nixpkgs/pull/366924 as well would be nice :slightly_smiling_face:

Thanks!
