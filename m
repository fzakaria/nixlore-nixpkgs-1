From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfs2btrfs: init at 20240115
Date: Tue, 19 Mar 2024 21:23:55 +0000
Message-ID: <297152.c2008159854@nixpkgs.nixlore.dev>
In-Reply-To: <297152@nixpkgs.nixlore.dev>
References: <297152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297152#issuecomment-2008159854
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [x] executables tested (just run, no FS conversion tested) on `x86_64-linux`
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden

##### Possible improvements

- Can you please squash the last two (package related) commits, and use the PR title as the commit message.
- Please make sure that `meta.description` follows: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes.
- Please ad [`meta.platforms`](https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms), otherwise binaries aren't prebuilt.

##### Comments

I did this review because of the recommendation in the PR template. If you want to and find some time you could also look at my PR: #297245
