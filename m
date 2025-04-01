From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove some unused patches files
Date: Tue, 01 Apr 2025 12:19:27 +0000
Message-ID: <394746.rc2022743563@nixpkgs.nixlore.dev>
In-Reply-To: <394746.rc2022080576@nixpkgs.nixlore.dev>
References: <394746@nixpkgs.nixlore.dev> <394746.rc2022080576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394746#discussion_r2022743563
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/patches/aw-watcher-vim/program_paths.patch b/pkgs/applications/editors/vim/plugins/patches/aw-watcher-vim/program_paths.patch

> unsure why eval didn't catch this

Because vim plugins are ignored.
