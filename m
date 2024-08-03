From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix silently fails, making updating dotnet packages impossible
Date: Sat, 03 Aug 2024 20:49:23 +0000
Message-ID: <331648.c2267146514@nixpkgs.nixlore.dev>
In-Reply-To: <331648@nixpkgs.nixlore.dev>
References: <331648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331648#issuecomment-2267146514
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about recent changes (including linked PR), but I remember having similar experience while running `fetch-deps` script a while ago (around April 2024).
It stopped at that same point with `Writing lock file...`
If you restart - it may finish successfully or stop at that same point again.
So by restarting it over and over it finished eventually.
