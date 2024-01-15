From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl: reliable downloads for large blobs (e.g. 4GiB)
Date: Mon, 15 Jan 2024 10:24:50 +0000
Message-ID: <281101.c1891815343@nixpkgs.nixlore.dev>
In-Reply-To: <281101@nixpkgs.nixlore.dev>
References: <281101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281101#issuecomment-1891815343
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was moved from `NixOS/nix` because this is a problem with the specific fixed-output-derivation that is declared in Nixpkgs; not an issue with the nix installer and most likely not a behavior that can be fixed in Nix itself.
In fact, it may well be a problem with developer.download.nvidia.com, but that is up to the @NixOS/cuda-maintainers to determine.
