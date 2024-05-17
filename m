From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbgate: init at 5.2.8
Date: Fri, 17 May 2024 17:28:56 +0000
Message-ID: <311405.rc1605351989@nixpkgs.nixlore.dev>
In-Reply-To: <311405.rc1605320760@nixpkgs.nixlore.dev>
References: <311405@nixpkgs.nixlore.dev> <311405.rc1605320760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311405#discussion_r1605351989
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbgate/package.nix b/pkgs/by-name/db/dbgate/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    maintainers = with maintainers; [ luftmensch-luftmensch ];
> +    changelog = "https://github.com/dbgate/dbgate/blob/master/CHANGELOG.md";
> +    mainProgram = "dbgate";
> +    platforms = [
> +      "x86_64-linux"
> +      "x86_64-darwin"
> +      "aarch64-linux"
> +    ];

Sadly no, I might nominate myself for the commit bit at some point tho haha.
