From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcrun breaks interactive applications
Date: Tue, 10 Dec 2024 17:13:10 +0000
Message-ID: <358795.c2532322191@nixpkgs.nixlore.dev>
In-Reply-To: <358795@nixpkgs.nixlore.dev>
References: <358795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358795#issuecomment-2532322191
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similarly this breaks `git commit` within a `nix develop` or when using `direnv` as the spawned `vim` doesn't work which is quite disruptive as you can't do development in a dev shell anymore.
