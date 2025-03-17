From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Mon, 17 Mar 2025 12:25:07 +0000
Message-ID: <389585.rc1998620875@nixpkgs.nixlore.dev>
In-Reply-To: <389585.rc1998559784@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.rc1998559784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r1998620875
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py b/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py
> @@ -0,0 +1,263 @@
> [...]
> +                    )
> +                continue
> +            return candidate_version
> +        print(
> +            "Error: not found compatible version.",
> +            file=sys.stderr,
> +        )
> +        sys.exit(1)

IMO - YAGNI - If we need it, we'll add it, right now it is not really needed.
