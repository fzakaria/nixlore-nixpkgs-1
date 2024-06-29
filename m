From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.copilot-node-server: init at 1.30.0
Date: Sat, 29 Jun 2024 21:59:16 +0000
Message-ID: <309722.c2198356395@nixpkgs.nixlore.dev>
In-Reply-To: <309722@nixpkgs.nixlore.dev>
References: <309722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309722#issuecomment-2198356395
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could this be done using [buildNpmPackage](https://nixos.org/manual/nixpkgs/stable/#javascript-buildNpmPackage)?
> 
> Is that recommended? I thought the way I did was the standard way ([nixos.org/manual/nixpkgs/stable/#javascript-adding-or-updating-packages](https://nixos.org/manual/nixpkgs/stable/#javascript-adding-or-updating-packages)).

Unfortunately, the manual is outdated in that regard. There's an ongoing effort to remove packages from the nodePackages set, as it is very difficult to maintain. See #229475 for more details. If you did repackage it with buildNpmPackage, that would be much better.
