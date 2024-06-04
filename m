From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photini: init at 2024.2.1
Date: Tue, 04 Jun 2024 13:30:45 +0000
Message-ID: <300749.rc1626016597@nixpkgs.nixlore.dev>
In-Reply-To: <300749.rc1624914880@nixpkgs.nixlore.dev>
References: <300749@nixpkgs.nixlore.dev> <300749.rc1624914880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300749#discussion_r1626016597
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/exiv2/default.nix b/pkgs/development/python-modules/exiv2/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Low level Python interface to the Exiv2 C++ library";
> +    homepage = "https://github.com/jim-easterbrook/python-exiv2";
> +    changelog = "https://python-exiv2.readthedocs.io/en/release-${version}/misc/changelog.html";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ zebreus ];
> +    platforms = platforms.all;

Thanks, didn't know that. I will just apply the suggestion and remove platforms altogether.
