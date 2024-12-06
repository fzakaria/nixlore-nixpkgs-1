From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] splice.nix: make pkgs splicedPackages when required
Date: Fri, 06 Dec 2024 17:13:27 +0000
Message-ID: <362499.c2523770491@nixpkgs.nixlore.dev>
In-Reply-To: <362499@nixpkgs.nixlore.dev>
References: <362499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362499#issuecomment-2523770491
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is intentionally referring to the unspliced current stage to avoid infinite recursions done with this?

`pkgsHostTarget`

Weird that the ofborg eval in https://github.com/NixOS/nixpkgs/pull/349316 didn't catch the inf rec but the actions eval did.
