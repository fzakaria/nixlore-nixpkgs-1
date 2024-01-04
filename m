From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalpel: init at 2.1
Date: Thu, 04 Jan 2024 20:18:50 +0000
Message-ID: <278750.rc1442213514@nixpkgs.nixlore.dev>
In-Reply-To: <278750.patch.5ec01e69b483@nixpkgs.nixlore.dev>
References: <278750@nixpkgs.nixlore.dev> <278750.patch.5ec01e69b483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278750#discussion_r1442213514
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalpel/package.nix b/pkgs/by-name/sc/scalpel/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sleuthkit";
> +    repo = "scalpel";
> +    rev = "35e1367";
> +    hash = "sha256-0lqU1CAcWXNw9WFa29BXla1mvABlzWV+hcozZyfR0oE=";
> +  };
> +
> +  nativeBuildInputs = [ autoconf automake libtool tre ];

```suggestion
  nativeBuildInputs = [ 
    autoreconfHook 
    libtool 
    tre 
  ];
```
