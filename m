From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schedule: init at 0-unstable-2025-03-17
Date: Sun, 24 Aug 2025 06:16:31 +0000
Message-ID: <419639.rc2296525645@nixpkgs.nixlore.dev>
In-Reply-To: <419639.rc2173172655@nixpkgs.nixlore.dev>
References: <419639@nixpkgs.nixlore.dev> <419639.rc2173172655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419639#discussion_r2296525645
X-GitHub-Login: Sigmanificient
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

no reply for upstream yet
