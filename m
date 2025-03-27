From: "Kernald" <Kernald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport 24.11] jetbrains: 2024.3.4 -> 2024.3.6; jetbrains: 2024.3 -> 2024.3.6; jetbrains.plugins: update
Date: Thu, 27 Mar 2025 22:31:30 +0000
Message-ID: <389208.c2759678238@nixpkgs.nixlore.dev>
In-Reply-To: <389208@nixpkgs.nixlore.dev>
References: <389208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389208#issuecomment-2759678238
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/commit/3cb55accd6d7ba25f24321c69c86eee539b2b316 having been merged, I believe this broke things for `nixos-24.11` again... we really need to find a way to update and backport those atomically, or preserve old versions of the plugins when updating that file.
