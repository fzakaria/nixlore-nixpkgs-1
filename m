From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/filesender: init
Date: Wed, 22 May 2024 05:41:02 +0000
Message-ID: <313473.rc1609289548@nixpkgs.nixlore.dev>
In-Reply-To: <313473.rc1609280660@nixpkgs.nixlore.dev>
References: <313473@nixpkgs.nixlore.dev> <313473.rc1609280660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313473#discussion_r1609289548
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filesender/separate_mutable_paths.patch b/pkgs/by-name/fi/filesender/separate_mutable_paths.patch
> @@ -0,0 +1,122 @@
> [...]
> +         // I found that leaving this with the _ as default
> +         // caused the implicit token to be stripped
> +diff --git a/includes/ConfigDefaults.php b/includes/ConfigDefaults.php
> +index 733550e7..8d99b5f0 100644
> +--- a/includes/ConfigDefaults.php
> ++++ b/includes/ConfigDefaults.php
> +@@ -224,7 +224,7 @@ $default = array(
> +     'log_facilities' => array(

This is source code of a patch, so I tried to minimize amount of changes to upstream code.
