From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schedule: init at 0-unstable-2025-03-17
Date: Fri, 27 Jun 2025 18:42:41 +0000
Message-ID: <419639.rc2172662549@nixpkgs.nixlore.dev>
In-Reply-To: <419639.rc2171334468@nixpkgs.nixlore.dev>
References: <419639@nixpkgs.nixlore.dev> <419639.rc2171334468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419639#discussion_r2172662549
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/schedule/package.nix b/pkgs/by-name/sc/schedule/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    gtk4
> +    json-glib
> +    libadwaita
> +    gettext
> +  ];
> +
> +  meta = {
> +    description = "Kanban-styled planner that aims to help you organize your week!";

just changed it, thank you!
