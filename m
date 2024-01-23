From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rusticl broken: "GLIBC_2.38 not found"
Date: Tue, 23 Jan 2024 17:09:18 +0000
Message-ID: <283259.c1906534477@nixpkgs.nixlore.dev>
In-Reply-To: <283259@nixpkgs.nixlore.dev>
References: <283259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283259#issuecomment-1906534477
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there some convenient command for figuring that out? I do have a few flakes set up (most notably nix-community/kde2nix) but they all have `inputs.nixpkgs.follows = "nixpkgs"` so my understanding is that they should use the same one?
