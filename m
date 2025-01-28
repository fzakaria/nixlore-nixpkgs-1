From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: don't build generated plugins on hydra
Date: Tue, 28 Jan 2025 09:31:47 +0000
Message-ID: <377508.c2618420718@nixpkgs.nixlore.dev>
In-Reply-To: <377508@nixpkgs.nixlore.dev>
References: <377508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377508#issuecomment-2618420718
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The drawback is that nixpkgs-review wouldn't test any massive rebuilds, but we can use [`build-by-path.sh`](https://gist.github.com/PerchunPak/38651e3bac112504eb69caa33eb18c3a) for that
> 
> Maybe implementing [Mic92/nixpkgs-review#430](https://github.com/Mic92/nixpkgs-review/issues/430) would also be a fix

I’d be a fan of up streaming that functionality. I use it all the time because I don’t actually care about eval either for building package sets when nix will only build what has changed.
