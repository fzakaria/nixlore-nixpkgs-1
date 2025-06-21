From: "Ten0" <Ten0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: obs-backgroundremoval fails to build with CUDA enabled
Date: Sat, 21 Jun 2025 00:26:09 +0000
Message-ID: <335605.c2993189970@nixpkgs.nixlore.dev>
In-Reply-To: <335605@nixpkgs.nixlore.dev>
References: <335605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335605#issuecomment-2993189970
X-GitHub-Login: Ten0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't see `pkgs.cudatoolkit` listed [here](https://search.nixos.org/packages?channel=25.05&from=0&size=50&sort=relevance&type=packages&query=cudatoolkit). Only `pkgs.cudaPackages.cudatoolkit`. Anyway, I'm not going to further investigate this.
Either of these two things fixed it for me.
