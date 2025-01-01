From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] ghostty: init at 1.0.1
Date: Wed, 01 Jan 2025 08:11:28 +0000
Message-ID: <369046.r2526797354@nixpkgs.nixlore.dev>
In-Reply-To: <369046@nixpkgs.nixlore.dev>
References: <369046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369046#pullrequestreview-2526797354
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, In the future of zig we might want to consider having a way of fetching deps like [nuget json](https://nixos.org/manual/nixpkgs/stable/#generating-and-updating-nuget-dependencies) for zig deps or doing the [cargo route](https://nixos.org/manual/nixpkgs/stable/#compiling-rust-applications-with-cargo) by fetching the zon file and then make a dep hash, but I would say this needs to be discussed with the [zig maintainers](https://github.com/NixOS/nixpkgs/blob/88195a94f390381c6afcdaa933c2f6ff93959cb4/pkgs/development/compilers/zig/0.13/default.nix#L114) first.

Reviewed-by: eveeifyeve <eveeifyeve@users.noreply.github.com>
