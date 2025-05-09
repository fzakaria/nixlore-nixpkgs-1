From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dap: drop
Date: Fri, 09 May 2025 14:47:50 +0000
Message-ID: <405596.c2866841920@nixpkgs.nixlore.dev>
In-Reply-To: <405596@nixpkgs.nixlore.dev>
References: <405596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405596#issuecomment-2866841920
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice find and thanks for doing cleanup work!

One thing that would be nice is adding an entry to `pkgs/top-level/aliases.nix`, so users using this package will get a nice error message. You can find an example [here](https://github.com/NixOS/nixpkgs/pull/405032/files).
