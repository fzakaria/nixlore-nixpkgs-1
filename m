From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Fri, 10 Oct 2025 12:25:48 +0000
Message-ID: <421125.rc2419855929@nixpkgs.nixlore.dev>
In-Reply-To: <421125.patch.87977474f180@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.patch.87977474f180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2419855929
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix

I would prefer nullable attr name here as well to avoid merges and allocations.
