From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Treewide Nix reformat pass 1 [skip treewide]
Date: Tue, 10 Dec 2024 21:32:10 +0000
Message-ID: <322537.c2532934880@nixpkgs.nixlore.dev>
In-Reply-To: <322537@nixpkgs.nixlore.dev>
References: <322537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322537#issuecomment-2532934880
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the "reformat everything on master/staging/staging-next together" approach didn't quite work out: master couldn't be automatically merged into staging-next anymore (same for staging-next into staging). Thanks to @wegank for taking care of fixing that by manually doing the staging merge!
