From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xp-pen-artist-pro-14-gen-2-driver: init at 4.0.4-240815
Date: Mon, 14 Oct 2024 17:46:28 +0000
Message-ID: <347984.c2411882915@nixpkgs.nixlore.dev>
In-Reply-To: <347984@nixpkgs.nixlore.dev>
References: <347984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347984#issuecomment-2411882915
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found out about https://github.com/NixOS/nixpkgs/pull/285660 which packages the v3 driver with a NixOS module, solving the issues I planned to fix (only running under root, no desktop file). Adding a v4 driver to that PR would be the best IMO, this PR can be closed then.
