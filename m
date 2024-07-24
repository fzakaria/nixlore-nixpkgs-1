From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coulr: init at 2.1.0
Date: Wed, 24 Jul 2024 08:20:12 +0000
Message-ID: <329516.rc1689351167@nixpkgs.nixlore.dev>
In-Reply-To: <329516.patch.fbfbd547fa40@nixpkgs.nixlore.dev>
References: <329516@nixpkgs.nixlore.dev> <329516.patch.fbfbd547fa40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329516#discussion_r1689351167
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coulr/package.nix b/pkgs/by-name/co/coulr/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    python3.pkgs.pygobject3
> +    libadwaita
> +    libportal-gtk4
> +    libnotify
> +  ];

```suggestion
  buildInputs = [
    libadwaita
    libportal-gtk4
    libnotify
  ];
  
  dependencies = [
    python3.pkgs.pygobject3
  ];
```
