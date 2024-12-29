From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dwlmsg: init at 0-unstable-YYYY-MM-DD
Date: Sun, 29 Dec 2024 22:59:24 +0000
Message-ID: <354700.rc1899205339@nixpkgs.nixlore.dev>
In-Reply-To: <354700.patch.dce27ba0f23b@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev> <354700.patch.dce27ba0f23b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700#discussion_r1899205339
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlmsg/default.nix b/pkgs/by-name/dw/dwlmsg/default.nix

You need to remove this file. You can use `nix-build -A dwlmsg` to build it locally.
