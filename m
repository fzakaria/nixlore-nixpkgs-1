From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revolt-desktop: darwin support
Date: Sun, 23 Jun 2024 04:21:40 +0000
Message-ID: <320128.r2134062457@nixpkgs.nixlore.dev>
In-Reply-To: <320128@nixpkgs.nixlore.dev>
References: <320128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320128#pullrequestreview-2134062457
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need to use overrideAttrs here? Can we not do it like [warp-terminal](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/wa/warp-terminal/package.nix)? (maybe not the best example)

If you have time please move this to `by-name` as well!
