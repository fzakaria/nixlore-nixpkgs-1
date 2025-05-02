From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: allow duplicated dependencies
Date: Fri, 02 May 2025 16:14:33 +0000
Message-ID: <387337.c2847608074@nixpkgs.nixlore.dev>
In-Reply-To: <387337@nixpkgs.nixlore.dev>
References: <387337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387337#issuecomment-2847608074
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quickly looking into how to resolve this I think it would be good idea to enumerate `cargo_lock_toml["package"]` in [line 224](https://github.com/NixOS/nixpkgs/pull/387337/files#diff-77d6ed0c1e97de400495829ad6c81d6da127ff83ff09d6d14ec9f887f46d4c67R244) and use index to generate subdirectories names
