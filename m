From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upcloud-cli: init at 3.14.0
Date: Wed, 08 Jan 2025 08:31:08 +0000
Message-ID: <368124.rc1906745844@nixpkgs.nixlore.dev>
In-Reply-To: <368124@nixpkgs.nixlore.dev>
References: <368124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368124#discussion_r1906745844
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/upcloud-cli/default.nix b/pkgs/tools/admin/upcloud-cli/default.nix

Rename as `pkgs/by-name/up/upcloud-cli/package.nix`, so the package is actually added to the package list.
