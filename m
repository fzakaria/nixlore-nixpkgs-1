From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgs.pulumi
Date: Fri, 27 Dec 2024 23:06:51 +0000
Message-ID: <351955.c2564082086@nixpkgs.nixlore.dev>
In-Reply-To: <351955@nixpkgs.nixlore.dev>
References: <351955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351955#issuecomment-2564082086
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know how to make `pkgs.pulumi` build again (see comments in #363539) but to be honest I'm too confused about how pulumi is meant to be used in NixOS to submit a PR. There's `pulumi.withPackages`, there's `pulumi-bin`, and there's pulumi-related packages in the Python package set (and possibly other languages, I only use Python). When I get pulumi working locally, it's usually with a venv and feels like a hack. What's the "intended" usage of all this stuff?
