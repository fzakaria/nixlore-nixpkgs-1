From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oama: init at 0.14
Date: Tue, 18 Jun 2024 08:04:55 +0000
Message-ID: <319267.c2175464337@nixpkgs.nixlore.dev>
In-Reply-To: <319267@nixpkgs.nixlore.dev>
References: <319267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319267#issuecomment-2175464337
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you'll have to remove the entry in `all-packages.nix` altogether. Only put the package in `pkgs/by-name` and rename the dependency directly to `http2_3_0_3`
