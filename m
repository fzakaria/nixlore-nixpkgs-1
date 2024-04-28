From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsForCross: add a way to create custom cross system package set
Date: Sun, 28 Apr 2024 20:58:24 +0000
Message-ID: <306625.r2027355406@nixpkgs.nixlore.dev>
In-Reply-To: <306625@nixpkgs.nixlore.dev>
References: <306625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306625#pullrequestreview-2027355406
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-1 on adding a function for this when `import pkgs.path { inherit (pkgs) config overlays; }` works fine.
