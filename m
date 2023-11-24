From: "cottand" <cottand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Outdated apple SDK `Security` framework
Date: Fri, 24 Nov 2023 14:28:58 +0000
Message-ID: <269646.c1825752514@nixpkgs.nixlore.dev>
In-Reply-To: <269646@nixpkgs.nixlore.dev>
References: <269646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269646#issuecomment-1825752514
X-GitHub-Login: cottand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! That explains everything. Keen to see that merged, then. In the meantime, do you have any workarounds/hacks to make `nix build` use the systems' present SDK? I realise this would break purity but that is a sacrifice I am willing to make until https://github.com/NixOS/nixpkgs/pull/229210 is merged
