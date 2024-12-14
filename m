From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.bk7231tools: init at 2.0.2
Date: Sat, 14 Dec 2024 19:38:36 +0000
Message-ID: <363371.rc1885367204@nixpkgs.nixlore.dev>
In-Reply-To: <363371.rc1875074906@nixpkgs.nixlore.dev>
References: <363371@nixpkgs.nixlore.dev> <363371.rc1875074906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363371#discussion_r1885367204
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bk/bk7231tools/package.nix b/pkgs/by-name/bk/bk7231tools/package.nix

Yes, it's a good idea to move both since `bk7231tools`' only dependencies come from `pythonPackages`.
