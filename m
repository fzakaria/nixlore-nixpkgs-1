From: "kraanzu" <kraanzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dooit: `2.2.0` -> `3.0.2`
Date: Sun, 10 Nov 2024 22:29:25 +0000
Message-ID: <354955.rc1835799758@nixpkgs.nixlore.dev>
In-Reply-To: <354955.rc1835768506@nixpkgs.nixlore.dev>
References: <354955@nixpkgs.nixlore.dev> <354955.rc1835768506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354955#discussion_r1835799758
X-GitHub-Login: kraanzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
> @@ -5,53 +5,62 @@
>    python311,
>    testers,
>    nix-update-script,
> +  extraPackages ? [ ],

No problemo! I eventually got that working. It was so frustrating but it worked out in the end :)
