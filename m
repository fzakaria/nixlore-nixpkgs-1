From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: crash when displaying Unicode characters
Date: Mon, 24 Feb 2025 14:06:02 +0000
Message-ID: <384729.c2678515154@nixpkgs.nixlore.dev>
In-Reply-To: <384729@nixpkgs.nixlore.dev>
References: <384729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384729#issuecomment-2678515154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it help if we would add those fonts to the fontconfig used here https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/we/wezterm/package.nix#L68 ?
