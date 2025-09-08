From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dness: init at 0.5.7
Date: Mon, 08 Sep 2025 16:43:28 +0000
Message-ID: <411007.rc2330794962@nixpkgs.nixlore.dev>
In-Reply-To: <411007.rc2283686144@nixpkgs.nixlore.dev>
References: <411007@nixpkgs.nixlore.dev> <411007.rc2283686144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411007#discussion_r2330794962
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dness/package.nix b/pkgs/by-name/dn/dness/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig";
> +  cargoHash = "sha256-WhSeNukPjgM7Cy8LWi/s1YGa5/UxsFU1NGL7vIUlU58=";
> +  # Many tests require network access.
> +  doCheck = false;
> +  meta = {
> +    description = "Dynamic DNS updating tool supporting a variety of providers";
> +    homepage = "https://github.com/nickbabcock/dness";
> +    maintainers = with lib.maintainers; [ logan-barnett ];

This is done, but GitHub isn't marking the section as outdated.
