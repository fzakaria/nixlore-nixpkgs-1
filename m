From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.memo: init at 0-unstable-2023-10-31
Date: Sun, 25 Feb 2024 02:16:23 +0000
Message-ID: <288105.rc1501729111@nixpkgs.nixlore.dev>
In-Reply-To: <288105.patch.b76dcf4604fa@nixpkgs.nixlore.dev>
References: <288105@nixpkgs.nixlore.dev> <288105.patch.b76dcf4604fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288105#discussion_r1501729111
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/memo.nix b/pkgs/applications/video/mpv/scripts/memo.nix
> @@ -0,0 +1,38 @@
> [...]
> +    description = "A recent files menu for mpv";
> +    homepage = "https://github.com/po5/memo";
> +    license = licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ purrpurrn ];
> +  };
> +}
> +
> +

Remove unnecessary lines.
