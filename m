From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw: 3.3.10 -> 3.4
Date: Wed, 17 Apr 2024 20:48:52 +0000
Message-ID: <293296.rc1569527475@nixpkgs.nixlore.dev>
In-Reply-To: <293296.patch.d9f0c7947673@nixpkgs.nixlore.dev>
References: <293296@nixpkgs.nixlore.dev> <293296.patch.d9f0c7947673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293296#discussion_r1569527475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -355,6 +355,7 @@ mapAliases ({
>  
>    gitter = throw "gitter has been removed since the client has been abandoned by upstream with the backend migration to Matrix"; # Added 2023-09-18
>    glide = throw "'glide' has been removed as it is unmaintained, please use Go modules instead"; # Added 2023-12-26
> +  glfw-wayland = throw "'glfw-wayland' has been removed as upstream now builds with Wayland by default. It is replaced by the regular 'glfw' package"; # Added 2024-03-31

We can just alias this
