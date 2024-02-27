From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt4all: rename `gpt4all-chat` in `gpt4all`
Date: Tue, 27 Feb 2024 22:37:40 +0000
Message-ID: <291132.rc1505100277@nixpkgs.nixlore.dev>
In-Reply-To: <291132.patch.3cdf5be0dcdc@nixpkgs.nixlore.dev>
References: <291132@nixpkgs.nixlore.dev> <291132.patch.3cdf5be0dcdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291132#discussion_r1505100277
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -411,6 +411,9 @@ mapAliases ({
>    govendor = throw "'govendor' has been removed as it is no longer maintained upstream, please use Go modules instead"; # Added 2023-12-26
>    gometer = throw "gometer has been removed from nixpkgs because goLance stopped offering Linux support"; # Added 2023-02-10
>    gprbuild-boot = gnatPackages.gprbuild-boot; # Added 2024-02-25;
> +
> +  gpt4all-chat = throw "gpt4all-chat has been renamed to gpt4all"; # Added 2024-02-27

I think you just alias first, especially in a project that doesn't have on-disk state. See https://github.com/NixOS/nixpkgs/commit/0c634976411118a2aace4fb6fe70cb398b73bc9a which gave about three years of aliasing prior to throwing.
