From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] adr-tools: init
Date: Wed, 13 Mar 2024 17:38:39 +0000
Message-ID: <287479.c1995127559@nixpkgs.nixlore.dev>
In-Reply-To: <287479@nixpkgs.nixlore.dev>
References: <287479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287479#issuecomment-1995127559
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that being able to use something from the cloned repo is a good argument considering that you could say that for any open source program. I think that wrapping it is more convenient for users, especially newer users who may encounter difficulty running scripts like they're used to on other POSIX systems. Also, it's not as if [nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/applications/misc/rofi-bluetooth/default.nix#L34) [doesn't](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/applications/misc/wofi-emoji/default.nix#L44) [have](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/tools/security/pass/default.nix#L150) [scripts](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/applications/misc/memo/default.nix#L41) [packaged.](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/applications/misc/fontpreview/default.nix#L27)

I agree that it's popularity should be looked at, but with 4.3k stars I'm sure that there are nix users that may find it useful considering the other much more niche software that is in nixpkgs. Personally I think that it's lack of commits is because it reached maturity, especially since it's on it's major version release, but this could be up for debate.
