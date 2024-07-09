From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomplate: 3.11.8 -> 4.1.0
Date: Tue, 09 Jul 2024 09:13:38 +0000
Message-ID: <325009.c2217108960@nixpkgs.nixlore.dev>
In-Reply-To: <325009@nixpkgs.nixlore.dev>
References: <325009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325009#issuecomment-2217108960
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You were probably able to remove the patching because the builder is now not able to find any tests, which is not an _entirely_ great situation.

Yes, I am pretty much aware of this. In general, it is recommended to set `subPackages` as it reduces build time and size of the output. That tests aren't executed is rather a misconception of the builder itself, which I tried to fix in https://github.com/NixOS/nixpkgs/pull/284568.
