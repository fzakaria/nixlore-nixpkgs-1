From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vzic: init at 0-unstable-2024-06-04
Date: Wed, 27 Mar 2024 04:52:31 +0000
Message-ID: <299093.rc1540459936@nixpkgs.nixlore.dev>
In-Reply-To: <299093.rc1540450820@nixpkgs.nixlore.dev>
References: <299093@nixpkgs.nixlore.dev> <299093.rc1540450820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299093#discussion_r1540459936
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vz/vzic/package.nix b/pkgs/by-name/vz/vzic/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/libical/vzicr";
> +    description = "A program to convert the IANA timezone database files into VTIMEZONE files compatible with the iCalendar specification";
> +    mainProgram = "vzic";
> +    platforms = platforms.unix;
> +  };

I can only approve the change for your maintainer pr, hopefully it will help.
