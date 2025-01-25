From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a crate that contains dangling symlinks fails
Date: Sat, 25 Jan 2025 06:39:31 +0000
Message-ID: <376590.c2613811444@nixpkgs.nixlore.dev>
In-Reply-To: <376590@nixpkgs.nixlore.dev>
References: <376590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376590#issuecomment-2613811444
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt @JohnRTitor @mmlb 

You have [recently](https://github.com/NixOS/nixpkgs/commits/master/pkgs/build-support/rust/import-cargo-lock.nix) touched `import-cargo-lock.nix`. Could you have a look into this?
