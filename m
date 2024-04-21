From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httm: 0.23.3 -> 0.31.6
Date: Sun, 21 Apr 2024 12:03:06 +0000
Message-ID: <267886.rc1573728934@nixpkgs.nixlore.dev>
In-Reply-To: <267886.patch.614d4642d2b9@nixpkgs.nixlore.dev>
References: <267886@nixpkgs.nixlore.dev> <267886.patch.614d4642d2b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267886#discussion_r1573728934
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/httm/default.nix b/pkgs/tools/filesystems/httm/default.nix
> @@ -6,29 +6,41 @@
> [...]
>      owner = "kimono-koans";
>      repo = pname;
>      rev = version;
> -    hash = "sha256-yia7GEPemFVHzTkhrL7HejQsFO1zwpdUtq4DLdm4s2g=";
> +    hash = "sha256-iASl4chx0vcS+SWK65URWqsGmucFUavKrDBnnaffLu8=";
>    };
>  
> +  cargoHash = "";

This shouldn’t be needed.
