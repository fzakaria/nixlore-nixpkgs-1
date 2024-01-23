From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent update causes VLC to segfault
Date: Tue, 23 Jan 2024 09:54:23 +0000
Message-ID: <283083.c1905686732@nixpkgs.nixlore.dev>
In-Reply-To: <283083@nixpkgs.nixlore.dev>
References: <283083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283083#issuecomment-1905686732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> zsh: segmentation fault (core dumped)  ./result/bin/cvlc

Can you check coredumpctl for more details?

Can you check if something like https://github.com/NixOS/nixpkgs/issues/45508#issuecomment-429656641 applies to your system?
