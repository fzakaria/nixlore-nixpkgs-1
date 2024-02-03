From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrefine: init at 3.7.7
Date: Sat, 03 Feb 2024 22:20:05 +0000
Message-ID: <265959.c1925470126@nixpkgs.nixlore.dev>
In-Reply-To: <265959@nixpkgs.nixlore.dev>
References: <265959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265959#issuecomment-1925470126
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> […] new packages should use `pkgs/by-name` now

Even if the second argument to `callPackage` isn't the default `{}`? (Here it's `{ jdk = jdk17; }`.)
