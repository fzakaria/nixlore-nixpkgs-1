From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Thu, 02 May 2024 14:25:07 +0000
Message-ID: <285941.r2035907508@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#pullrequestreview-2035907508
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Please move to `pkgs/by-name`. See README.md in that path on how to create packages there. Other paths need a toplevel or package set registry, e.g. `pkgs/top-level/all-packages.nix`
2. We have .NET derivation function. See https://nixos.org/manual/nixpkgs/unstable/#dotnet
