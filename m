From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kafka: versions cleanup and drop older
Date: Sat, 10 Feb 2024 02:02:54 +0000
Message-ID: <287036.c1936810923@nixpkgs.nixlore.dev>
In-Reply-To: <287036@nixpkgs.nixlore.dev>
References: <287036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287036#issuecomment-1936810923
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking good regarding `pkgs/by-name`! Make sure to create aliases for the removed attributes in `aliases.nix` though, otherwise people won't know why they're removed.
