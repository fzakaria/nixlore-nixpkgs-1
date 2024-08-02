From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nix 2.24.1; nixVersions.latest: 2.23.3 -> 2.24.1
Date: Fri, 02 Aug 2024 10:32:19 +0000
Message-ID: <331720.rc1701665392@nixpkgs.nixlore.dev>
In-Reply-To: <331720.patch.5f7514af7ec3@nixpkgs.nixlore.dev>
References: <331720@nixpkgs.nixlore.dev> <331720.patch.5f7514af7ec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331720#discussion_r1701665392
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -184,6 +184,12 @@ in lib.makeExtensible (self: ({
>      self_attribute_name = "nix_2_23";
>    };
>  
> +  nix_2_24 = common {
> +    version = "2.24.1";
> +    hash = "sha256-3yFEvUDPB7GlCMI9I5VV+HXMVOT38h3lnw01nIXU2F4=";
> +    self_attribute_name = "nix_2_24";
> +  };

You need the SDK stuff from `nixVersions.git` for this to work on `x86_64-darwin`.
