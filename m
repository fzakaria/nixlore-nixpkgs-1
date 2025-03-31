From: "Kernald" <Kernald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport 24.11] jetbrains: 2024.3.4 -> 2024.3.6; jetbrains: 2024.3 -> 2024.3.6; jetbrains.plugins: update
Date: Mon, 31 Mar 2025 10:01:04 +0000
Message-ID: <389208.c2765750633@nixpkgs.nixlore.dev>
In-Reply-To: <389208@nixpkgs.nixlore.dev>
References: <389208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389208#issuecomment-2765750633
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, with #393659 (`nixpkgs.url = "github:JuliusFreudenberger/nixpkgs/backport-389747";`), I still get this:

```
error: Jetbrains IDEs with build 243.25659.59 are not in nixpkgs. Try update_plugins.py with --with-build?
```

Which is a more recent build than the one that failed in #389756, but the same as `nixos-24.11` as of today.
