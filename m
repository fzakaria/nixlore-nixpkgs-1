From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport 24.11] jetbrains: 2024.3.4 -> 2024.3.6; jetbrains: 2024.3 -> 2024.3.6; jetbrains.plugins: update
Date: Mon, 17 Mar 2025 22:14:33 +0000
Message-ID: <389208.c2731054248@nixpkgs.nixlore.dev>
In-Reply-To: <389208@nixpkgs.nixlore.dev>
References: <389208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389208#issuecomment-2731054248
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 24.11 I currently get the error: `error: Jetbrains IDEs with build 243.24978.55 are not in nixpkgs. Try update_plugins.py with --with-build?` and this PR fixes that for me.
