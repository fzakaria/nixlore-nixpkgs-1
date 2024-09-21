From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] globalprotect-openconnect: add core logic and packages for 2.x releases
Date: Sat, 21 Sep 2024 22:11:19 +0000
Message-ID: <316526.rc1769663205@nixpkgs.nixlore.dev>
In-Reply-To: <316526.patch.2b0ff836a9e3@nixpkgs.nixlore.dev>
References: <316526@nixpkgs.nixlore.dev> <316526.patch.2b0ff836a9e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316526#discussion_r1769663205
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -555,6 +555,7 @@ mapAliases ({
>    glide = throw "'glide' has been removed as it is unmaintained, please use Go modules instead"; # Added 2023-12-26
>    glfw-wayland = glfw; # Added 2024-04-19
>    glfw-wayland-minecraft = glfw3-minecraft; # Added 2024-05-08
> +  globalprotect-openconnect = throw "'globalprotect-openconnect' has been renamed to/replaced by 'gpauth' and 'gpconnect'"; # Added 2024-09-21

I assume this line meant to say 'gpclient' rather than 'gpconnect'? Thanks for making this commit.
