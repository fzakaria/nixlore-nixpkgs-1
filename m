From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python312Packages.pip-chill: init at 1.0.3
Date: Tue, 09 Jul 2024 10:57:12 +0000
Message-ID: <325625.rc1670286750@nixpkgs.nixlore.dev>
In-Reply-To: <325625@nixpkgs.nixlore.dev>
References: <325625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325625#discussion_r1670286750
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip-chill/default.nix b/pkgs/development/python-modules/pip-chill/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = {
> +    description = "A more relaxed `pip freeze`";
> +    homepage = ";https://github.com/rbanffy/pip-chill";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ tochiaha ];
> +    mainProgram = "pip-chill";
> +    platforms = lib.platforms.all;

I think `platforms` is uneeded
