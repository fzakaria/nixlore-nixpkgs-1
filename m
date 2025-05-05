From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.k3s: There is no way of uninstalling, breaking reproducibility
Date: Mon, 05 May 2025 18:17:04 +0000
Message-ID: <404216.c2851921341@nixpkgs.nixlore.dev>
In-Reply-To: <404216@nixpkgs.nixlore.dev>
References: <404216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404216#issuecomment-2851921341
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would agree, perhaps porting the `k3s-uninstall.sh` script would also be helpful. I just found the source for that [here](https://github.com/k3s-io/k3s/blob/c2efae3e1cf4a3e761ec297edd542504d7166b46/install.sh#L874) and I may take a stab at it, time permitting.
