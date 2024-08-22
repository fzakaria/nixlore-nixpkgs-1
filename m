From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kazv: init at 0.5.0
Date: Thu, 22 Aug 2024 11:42:58 +0000
Message-ID: <334844.rc1726898461@nixpkgs.nixlore.dev>
In-Reply-To: <334844.patch.3362afaee0d5@nixpkgs.nixlore.dev>
References: <334844@nixpkgs.nixlore.dev> <334844.patch.3362afaee0d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334844#discussion_r1726898461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkazv/package.nix b/pkgs/by-name/li/libkazv/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    libmicrohttpd
> +    olm
> +    nlohmann_json
> +    zug
> +  ];
> +
> +  cmakeFlags = [
> +    # Catch2::Catch2WithMain target isn't found

Maybe because we have no catch2 in the dependencies?
