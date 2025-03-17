From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Mar 2025 19:18:01 +0000
Message-ID: <374647.rc1999461592@nixpkgs.nixlore.dev>
In-Reply-To: <374647.rc1999065204@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.rc1999065204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1999461592
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3301,6 +3301,18 @@ with pkgs;
>  
>    fastlane = callPackage ../tools/admin/fastlane { };
>  
> +  firezone-server-api = callPackage ../by-name/fi/firezone-server/package.nix {
> +    mixReleaseName = "api";
> +  };

Lets try!
