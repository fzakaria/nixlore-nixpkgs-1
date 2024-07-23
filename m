From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.leanblueprint: init at 0.0.10
Date: Tue, 23 Jul 2024 02:06:36 +0000
Message-ID: <328918.c2244113108@nixpkgs.nixlore.dev>
In-Reply-To: <328918@nixpkgs.nixlore.dev>
References: <328918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328918#issuecomment-2244113108
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an afterthought but it'd also be ok to add [`leanblueprint = toPythonApplication python3Packages.leanblueprint`](https://nixos.org/manual/nixpkgs/unstable/#topythonapplication-function) to `all-packages.nix`
