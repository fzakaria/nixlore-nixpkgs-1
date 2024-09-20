From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: iproute2mac
Date: Fri, 20 Sep 2024 11:45:38 +0000
Message-ID: <343050.c2363539263@nixpkgs.nixlore.dev>
In-Reply-To: <343050@nixpkgs.nixlore.dev>
References: <343050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343050#issuecomment-2363539263
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's already packaged at https://github.com/NixOS/nixpkgs/blob/039db25806f936e6a4ad3ab3efd0689a8cc7c23e/pkgs/os-specific/darwin/iproute2mac/default.nix#L5

You need to reference it as `darwin.iproute2mac` though.
