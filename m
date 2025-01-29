From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.tailwindcss: drop and replace with alias to pkgs.tailwindcss
Date: Wed, 29 Jan 2025 11:53:35 +0000
Message-ID: <364323.rc1933747257@nixpkgs.nixlore.dev>
In-Reply-To: <364323.rc1887729140@nixpkgs.nixlore.dev>
References: <364323@nixpkgs.nixlore.dev> <364323.rc1887729140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364323#discussion_r1933747257
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix

Ah, just realized this is failing to evaluate because aliases are disabled in CI
