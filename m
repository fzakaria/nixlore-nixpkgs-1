From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] localsend: remove absolute path in desktop entry
Date: Mon, 14 Oct 2024 18:34:48 +0000
Message-ID: <348584.rc1799937361@nixpkgs.nixlore.dev>
In-Reply-To: <348584.patch.6c4df89baca2@nixpkgs.nixlore.dev>
References: <348584@nixpkgs.nixlore.dev> <348584.patch.6c4df89baca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348584#discussion_r1799937361
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix

Also make sure to remove `substituteInPlace $out/share/applications/*.desktop --subst-var out` in L50
