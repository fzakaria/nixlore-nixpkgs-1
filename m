From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: update homepages, vcprompt: move to maintained fork
Date: Sun, 19 Jan 2025 09:37:37 +0000
Message-ID: <371209.rc1921511769@nixpkgs.nixlore.dev>
In-Reply-To: <371209.rc1921350756@nixpkgs.nixlore.dev>
References: <371209@nixpkgs.nixlore.dev> <371209.rc1921350756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371209#discussion_r1921511769
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1399,6 +1399,7 @@ mapAliases {
>    vaultwarden-vault = vaultwarden.webvault; # Added 2022-12-13
>    varnish74 = throw "varnish 7.4 is EOL. Either use the LTS or upgrade."; # Added 2024-10-31
>    varnish74Packages = throw "varnish 7.4 is EOL. Either use the LTS or upgrade."; # Added 2024-10-31
> +  vcprompt = throw "vcprompt has been removed since the source code and homepage are no longer online"; # Added 2025-01-05

That looks like a promising fork, I must have missed it in my initial search. I'll check if we can use it for our package.
