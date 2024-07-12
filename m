From: "SoraTenshi" <SoraTenshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokyonight-gtk-theme: unstable-2023-05-31 -> 0-unstable-2024-06-27
Date: Fri, 12 Jul 2024 08:57:39 +0000
Message-ID: <323506.c2225134249@nixpkgs.nixlore.dev>
In-Reply-To: <323506@nixpkgs.nixlore.dev>
References: <323506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323506#issuecomment-2225134249
X-GitHub-Login: SoraTenshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this PR also ignored the "storm" variant?
At least the theme is now broken on my flake, using the package `themechange` for gtk it also revealed this exact issue.
