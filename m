From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Mon, 09 Dec 2024 17:31:47 +0000
Message-ID: <362278.rc1876397465@nixpkgs.nixlore.dev>
In-Reply-To: <362278.patch.bccae9e7c0f2@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.patch.bccae9e7c0f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1876397465
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -236,31 +236,203 @@ the upstream repository and you are inside it.
> [...]
> +  {
> +    "pname": "Tmds.DBus.Protocol",
> +    "version": "0.16.0",
> +    "hash": "sha256-vKYEaa1EszR7alHj48R8G3uYArhI+zh2ZgiBv955E98="
> +  }
>  ]
> +
>  ```

It'd be nice to find a shorter example for the docs, maybe 5-10 dependencies?
