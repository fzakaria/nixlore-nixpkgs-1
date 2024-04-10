From: "vhyrro" <vhyrro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.neorg: init at 8.4.0-1
Date: Wed, 10 Apr 2024 14:32:29 +0000
Message-ID: <302442.c2047719819@nixpkgs.nixlore.dev>
In-Reply-To: <302442@nixpkgs.nixlore.dev>
References: <302442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302442#issuecomment-2047719819
X-GitHub-Login: vhyrro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto both rocks.nvim and luarocks.nvim properly handle multiple versions of the same dependency. It probably isn't a large deal to upgrade to nio 1.9 but upper bounded dependencies are important to prevent breaking changes of dependencies to break the upstream package like Neorg in this case, therefore you being able to support it is quite important :p
