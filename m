From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Aws updates
Date: Fri, 15 Nov 2024 23:45:56 +0000
Message-ID: <340368.rc1844672827@nixpkgs.nixlore.dev>
In-Reply-To: <340368.patch.83c4a9c338d8@nixpkgs.nixlore.dev>
References: <340368@nixpkgs.nixlore.dev> <340368.patch.83c4a9c338d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340368#discussion_r1844672827
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-c-common/package.nix b/pkgs/by-name/aw/aws-c-common/package.nix

We can reenable the `sba_metrics` test on musl as it has been fixed upstream
