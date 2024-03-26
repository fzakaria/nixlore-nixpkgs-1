From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: 29.2 -> 29.3
Date: Tue, 26 Mar 2024 07:20:16 +0000
Message-ID: <298664.c2019549027@nixpkgs.nixlore.dev>
In-Reply-To: <298664@nixpkgs.nixlore.dev>
References: <298664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298664#issuecomment-2019549027
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI failures on darwin seems not relevant
> error: a 'x86_64-linux' with features {} is required to build '/nix/store/4mzih4iaxjwslnnnfa1z5whzb8fv993m-Xresources-Xft.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}


Given that some tests have been done, let's merge this.
