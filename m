From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainfrog: init at 0.2.4
Date: Wed, 25 Sep 2024 11:51:56 +0000
Message-ID: <342487.c2373865944@nixpkgs.nixlore.dev>
In-Reply-To: <342487@nixpkgs.nixlore.dev>
References: <342487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342487#issuecomment-2373865944
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Done.
> 
> Is there a way I can find out these Darwin dependencies by myself, without having to rely on people that can build for Darwin? Is there something I can check in the upstream repo, or something else?

https://github.com/nix-community/nix-init does a good job of detecting what frameworks are needed based dependencies used (at least for Cargo deps, possibly for other package builders as well but I mostly use it with Rust packages). Other than that I'm not sure, mostly trial and error if it doesn't take forever to build 😅
