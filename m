From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licensure: Init at 0.3.2
Date: Sat, 23 Dec 2023 18:28:36 +0000
Message-ID: <276339.rc1435672581@nixpkgs.nixlore.dev>
In-Reply-To: <276339.patch.2ee82b8bb135@nixpkgs.nixlore.dev>
References: <276339@nixpkgs.nixlore.dev> <276339.patch.2ee82b8bb135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276339#discussion_r1435672581
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/licensure/package.nix b/pkgs/by-name/li/licensure/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A FOSS License management tool for your projects";
> +    homepage = "https://github.com/chasinglogic/licensure";
> +    license = licenses.gpl3Plus;
> +    maintainers = [ maintainers.soispha ];
> +  };

`meta.mainProgram` should be set
