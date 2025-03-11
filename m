From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eigen_3_4_0: init at 3.4.0, migrate eigen{,2,_3_4_0} to by-name
Date: Tue, 11 Mar 2025 22:52:36 +0000
Message-ID: <389101.rc1990232746@nixpkgs.nixlore.dev>
In-Reply-To: <389101.rc1990229567@nixpkgs.nixlore.dev>
References: <389101@nixpkgs.nixlore.dev> <389101.rc1990229567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389101#discussion_r1990232746
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigen_3_4_0/package.nix b/pkgs/by-name/ei/eigen_3_4_0/package.nix

to satisfy nixpkgs-vet we still have to add a file at `pkgs/by-name/ei/eigen_3_4_0/package.nix` rather than `all-packages.nix`, unless you want to expose `eigen_3_4_0` in `eigen.passthru`?
