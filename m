From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option in nix-ld module to load all libraries installed in the system
Date: Mon, 11 Nov 2024 19:55:06 +0000
Message-ID: <354513.c2468922143@nixpkgs.nixlore.dev>
In-Reply-To: <354513@nixpkgs.nixlore.dev>
References: <354513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354513#issuecomment-2468922143
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora you can create a list of libraries one would get if installing one of the big desktop environments. One can assume that this wouldn't cause a lot of extra downloads because it's already in the runtime closure. Alternatively package manager such as flatpack also have a base set of libraries they provide, I believe.
