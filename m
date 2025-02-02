From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] changelogging: init at 0.7.0
Date: Sun, 02 Feb 2025 17:41:09 +0000
Message-ID: <372645.rc1938542047@nixpkgs.nixlore.dev>
In-Reply-To: <372645.patch.3ad21240eb23@nixpkgs.nixlore.dev>
References: <372645@nixpkgs.nixlore.dev> <372645.patch.3ad21240eb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372645#discussion_r1938542047
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/changelogging/package.nix b/pkgs/by-name/ch/changelogging/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  cargoHash = "sha256-aV0Jf/szJq4x6590WPLG8ctB7CR6k+yiR69GcEcbPhI=";
> +
> +  meta = with lib; {
> +    description = "Building changelogs from fragments";
> +    homepage = "https://github.com/nekitdev/${pname}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ nekitdev ];
> +    mainProgram = pname;

Do not over-use `pname`. Write the name manually.
