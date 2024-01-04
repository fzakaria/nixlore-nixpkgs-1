From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-mirror: init at 0.5.4
Date: Thu, 04 Jan 2024 22:38:11 +0000
Message-ID: <278162.rc1442316194@nixpkgs.nixlore.dev>
In-Reply-To: <278162.rc1439305850@nixpkgs.nixlore.dev>
References: <278162@nixpkgs.nixlore.dev> <278162.rc1439305850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278162#discussion_r1442316194
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apt-mirror/package.nix b/pkgs/by-name/ap/apt-mirror/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool that provides the ability to mirror any parts of apt sources";
> +    homepage = "https://github.com/apt-mirror/apt-mirror";
> +    changelog = "https://github.com/apt-mirror/apt-mirror/blob/${src.rev}/CHANGELOG";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ ];

Yes new packages *MUST* have a maintainer. Packages might get an empty list of maintainers if people aren't careful while reviewing prs or if someone steps away from the Project or if the maintainer is inactive for multiple months.
