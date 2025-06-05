From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikiman: package sources
Date: Thu, 05 Jun 2025 23:16:12 +0000
Message-ID: <414346.rc2130870124@nixpkgs.nixlore.dev>
In-Reply-To: <414346.rc2130599167@nixpkgs.nixlore.dev>
References: <414346@nixpkgs.nixlore.dev> <414346.rc2130599167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414346#discussion_r2130870124
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wikiman/update.nu b/pkgs/by-name/wi/wikiman/update.nu

I actually tried to write this in bash + jq but then I realized there's no way to call `nix store prefetch-file` inside the jq language, whereas Nushell just makes it work :p
