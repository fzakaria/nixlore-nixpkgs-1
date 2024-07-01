From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mindustry
Date: Mon, 01 Jul 2024 20:24:52 +0000
Message-ID: <323856.c2200960472@nixpkgs.nixlore.dev>
In-Reply-To: <323856@nixpkgs.nixlore.dev>
References: <323856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323856#issuecomment-2200960472
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`minindustry` is building at `master`: https://termbin.com/h5j0

Please, always test software in master.

There is nothing to be done here. Since `master` is already correct, and `unstable` is a delayed build of master, which only depends on hydra catching up in builds to it. In case, you want to use this right now, you can use package from `master` or `unstable-small` directly. But this is a matter of configuration on your side, not nixpkgs.
