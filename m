From: "yavko" <yavko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ironbar systemd support
Date: Fri, 13 Dec 2024 00:04:52 +0000
Message-ID: <311084.c2540251249@nixpkgs.nixlore.dev>
In-Reply-To: <311084@nixpkgs.nixlore.dev>
References: <311084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311084#issuecomment-2540251249
X-GitHub-Login: yavko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote the module in the original source code, however since the original module is meant for home-manager it doesn't really makes sense for nixpkgs, unless there are systemd user unit targets for various Wayland compositors in nixpkgs, which iirc there aren't.
