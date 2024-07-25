From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce nixfmt on new files and changed files that were already formatted
Date: Thu, 25 Jul 2024 07:06:41 +0000
Message-ID: <326407.c2249609208@nixpkgs.nixlore.dev>
In-Reply-To: <326407@nixpkgs.nixlore.dev>
References: <326407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326407#issuecomment-2249609208
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even though i don't really understand whats the difference between it and `nix-shell -p nixfmt-rfc-style`

In most cases there should be no tangible difference, afaik. However in some cases the version used by the shell (and CI) may be different to the version in nixos-unstable.
