From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webtunnel: init at unstable-2023-10-16
Date: Mon, 02 Dec 2024 06:00:52 +0000
Message-ID: <277487.rc1865269972@nixpkgs.nixlore.dev>
In-Reply-To: <277487.patch.cbe9c7b49238@nixpkgs.nixlore.dev>
References: <277487@nixpkgs.nixlore.dev> <277487.patch.cbe9c7b49238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277487#discussion_r1865269972
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webtunnel/package.nix b/pkgs/by-name/we/webtunnel/package.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, buildGoModule

Please format with the new formatter.
