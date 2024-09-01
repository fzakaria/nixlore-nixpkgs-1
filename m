From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: init at 0.40.4
Date: Sun, 01 Sep 2024 17:29:48 +0000
Message-ID: <337331.rc1740166211@nixpkgs.nixlore.dev>
In-Reply-To: <337331.rc1740155624@nixpkgs.nixlore.dev>
References: <337331@nixpkgs.nixlore.dev> <337331.rc1740155624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337331#discussion_r1740166211
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  writeShellApplication,
> +  curl,
> +  yq,
> +  common-updater-scripts,
> +}:
> +let
> +  pname = "cursor";
> +  version = "0.40.1";

Ugh. ${BADWORD}

Fixed
