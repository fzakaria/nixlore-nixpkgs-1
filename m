From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: Don't search for config when using list-generations
Date: Tue, 23 Apr 2024 17:42:19 +0000
Message-ID: <302267.c2073016633@nixpkgs.nixlore.dev>
In-Reply-To: <302267@nixpkgs.nixlore.dev>
References: <302267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302267#issuecomment-2073016633
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point is that you don't need to search `NIX_PATH` / know where the config is located if you're just listing generations
