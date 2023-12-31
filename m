From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remote-desktop-manager: init at 2023.3.1.4
Date: Sun, 31 Dec 2023 11:57:11 +0000
Message-ID: <277724.rc1438871911@nixpkgs.nixlore.dev>
In-Reply-To: <277724.patch.91da8c956277@nixpkgs.nixlore.dev>
References: <277724@nixpkgs.nixlore.dev> <277724.patch.91da8c956277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277724#discussion_r1438871911
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4594,6 +4594,12 @@
> [...]
>      name = "Diffumist";
>    };
> +  Dines97 = {
> +    name = "Denis Kaynar";
> +    email = "kaynar.denis@gmail.com";
> +    github = "Dines97";
> +    githubId = 19364873;
> +  };

Please split this hunk into a separate commit: "maintainers: Add Dines97"
