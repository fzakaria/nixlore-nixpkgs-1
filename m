From: "remexre" <remexre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azuki: init at 0-unstable-2021-07-02
Date: Tue, 16 Jul 2024 15:08:33 +0000
Message-ID: <325611.rc1679588257@nixpkgs.nixlore.dev>
In-Reply-To: <325611.patch.4e59adccb695@nixpkgs.nixlore.dev>
References: <325611@nixpkgs.nixlore.dev> <325611.patch.4e59adccb695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325611#discussion_r1679588257
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azuki/package.nix b/pkgs/by-name/az/azuki/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  '';
> +
> +  meta = {
> +    lib.homepage = "http://azukifont.com/font/azuki.html";
> +    lib.description = "Azuki Font";
> +    lib.license = lib.licenses.unfree;
> +    lib.platforms = lib.platforms.all;
> +    lib.maintainers = with lib.maintainers; [ nyadiia ];

should these just be `homepage = ...;`, etc?
