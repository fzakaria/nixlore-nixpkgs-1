From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labwc-menu-generator: init at unstable-2023-10-31
Date: Fri, 05 Jan 2024 21:30:15 +0000
Message-ID: <278491.c1879278717@nixpkgs.nixlore.dev>
In-Reply-To: <278491@nixpkgs.nixlore.dev>
References: <278491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278491#issuecomment-1879278717
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project has a `t` directory for `Perl`'s prove tests. I've tested locally and they succeed by adding `perl` to `nativeCheckInputs`. Any reason not to have `doCheck = true;`?
