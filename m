From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schedule: init at 0-unstable-2025-03-17
Date: Sat, 28 Jun 2025 08:28:08 +0000
Message-ID: <419639.rc2173172655@nixpkgs.nixlore.dev>
In-Reply-To: <419639.patch.b4cd4ab074fd@nixpkgs.nixlore.dev>
References: <419639@nixpkgs.nixlore.dev> <419639.patch.b4cd4ab074fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419639#discussion_r2173172655
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/schedule/package.nix b/pkgs/by-name/sc/schedule/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    gettext
> +  ];
> +
> +  meta = {
> +    description = "Kanban-styled planner that aims to help you organize your week";
> +    mainProgram = "thisweekinmylife";
> +    homepage = "https://github.com/zhrexl/ThisWeekInMyLife";
> +    license = lib.licenses.gpl3Only;

Ask upstream why this is AGPL. It should be a mistake.

https://github.com/zhrexl/ThisWeekInMyLife/blob/main/data/io.github.zhrexl.thisweekinmylife.appdata.xml.in#L9

Still it should be `gpl3Plus` or `agpl3Plus`.

https://github.com/search?q=repo%3Azhrexl%2FThisWeekInMyLife%20gpl&type=code
