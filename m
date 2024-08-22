From: "tusooa" <tusooa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kazv: init at 0.5.0
Date: Thu, 22 Aug 2024 13:03:32 +0000
Message-ID: <334844.rc1727017545@nixpkgs.nixlore.dev>
In-Reply-To: <334844.rc1726898461@nixpkgs.nixlore.dev>
References: <334844@nixpkgs.nixlore.dev> <334844.rc1726898461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334844#discussion_r1727017545
X-GitHub-Login: tusooa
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

I don't use nix but https://github.com/XYenon/nur-packages has a packaging of kazv & libkazv, you might want to refer to that.
