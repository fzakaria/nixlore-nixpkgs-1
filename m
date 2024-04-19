From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/filesender: init
Date: Fri, 19 Apr 2024 16:34:04 +0000
Message-ID: <305132.rc1572639071@nixpkgs.nixlore.dev>
In-Reply-To: <305132.patch.1c94d744aca3@nixpkgs.nixlore.dev>
References: <305132@nixpkgs.nixlore.dev> <305132.patch.1c94d744aca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305132#discussion_r1572639071
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filesender/separate_log_dir.patch b/pkgs/by-name/fi/filesender/separate_log_dir.patch
> @@ -0,0 +1,60 @@
> +diff --git a/config/csrf-protector-config.php b/config/csrf-protector-config.php

Could you add comments to patches explaining what they do?
