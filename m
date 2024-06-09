From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcdreforged: init at 2.12.3
Date: Sun, 09 Jun 2024 20:09:23 +0000
Message-ID: <312413.rc1632383203@nixpkgs.nixlore.dev>
In-Reply-To: <312413.patch.1bef9c7f26d8@nixpkgs.nixlore.dev>
References: <312413@nixpkgs.nixlore.dev> <312413.patch.1bef9c7f26d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312413#discussion_r1632383203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcdreforged/package.nix b/pkgs/by-name/mc/mcdreforged/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  python3,
> +  testers,
> +  mcdreforged,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "mcdreforged";
> +  version = "2.12.3";

You should specific pyproject = true or format if that doesn't work
