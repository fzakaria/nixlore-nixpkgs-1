From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.tailwindcss: drop and replace with alias to pkgs.tailwindcss
Date: Tue, 28 Jan 2025 17:43:54 +0000
Message-ID: <364323.rc1932610854@nixpkgs.nixlore.dev>
In-Reply-To: <364323.rc1887729140@nixpkgs.nixlore.dev>
References: <364323@nixpkgs.nixlore.dev> <364323.rc1887729140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364323#discussion_r1932610854
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix

What if you use `pkgs.tailwindcss` there?
