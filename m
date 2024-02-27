From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt4all: rename `gpt4all-chat` in `gpt4all`
Date: Tue, 27 Feb 2024 22:44:48 +0000
Message-ID: <291132.rc1505105449@nixpkgs.nixlore.dev>
In-Reply-To: <291132.rc1505100277@nixpkgs.nixlore.dev>
References: <291132@nixpkgs.nixlore.dev> <291132.rc1505100277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291132#discussion_r1505105449
X-GitHub-Login: drupol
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

I see, thanks.
Is it still relevant even if the derivation is just 3 weeks old? (https://github.com/NixOS/nixpkgs/pull/285719)
