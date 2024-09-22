From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] protonvpn-gui: 4.4.4 -> 4.6.0
Date: Sun, 22 Sep 2024 09:39:06 +0000
Message-ID: <343204.c2366386171@nixpkgs.nixlore.dev>
In-Reply-To: <343204@nixpkgs.nixlore.dev>
References: <343204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343204#issuecomment-2366386171
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building the ".so" file for the python-bindings worked easily - prepared the code to merge them into one package I would expect that makes sense as they are in the same repo?

I also think that they should be in a single package since that is also the way they were packaged upstream.

Regarding the build artifacts, I don't know the reason why that is happening or have an idea. Sorry about this.

P.S.: I know that is work in progress, but on the changes branch, the meta was not updated for the packages.
