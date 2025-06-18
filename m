From: "MrMebelMan" <MrMebelMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-mcp-server: init at 0.5.4
Date: Wed, 18 Jun 2025 14:25:56 +0000
Message-ID: <417101.rc2154753595@nixpkgs.nixlore.dev>
In-Reply-To: <417101.rc2154110751@nixpkgs.nixlore.dev>
References: <417101@nixpkgs.nixlore.dev> <417101.rc2154110751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417101#discussion_r2154753595
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-mcp-server/default.nix b/pkgs/development/python-modules/django-mcp-server/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    django
> +    djangorestframework
> +    inflection
> +    mcp
> +    uritemplate
> +  ];
> +
> +  postInstall = ''

![image](https://github.com/user-attachments/assets/ad0ca395-525f-4a59-bcbe-98eda4bae12b)

I've just created a new django app, added mcp_server to the installed apps - looks like it's working, no errors
