From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q5go: init at 2.1.3
Date: Sun, 17 Nov 2024 16:23:50 +0000
Message-ID: <300324.rc1845515125@nixpkgs.nixlore.dev>
In-Reply-To: <300324.patch.ebace4b0e076@nixpkgs.nixlore.dev>
References: <300324@nixpkgs.nixlore.dev> <300324.patch.ebace4b0e076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300324#discussion_r1845515125
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/q5/q5go/package.nix b/pkgs/by-name/q5/q5go/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeBuildInputs = [
> +    libsForQt5.wrapQtAppsHook
> +    pkg-config
> +    autoreconfHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "A tool for Go players: SGF editor, analysis tool, game database and pattern search tool, IGS client";

```suggestion
    description = "Tool for Go players: SGF editor, analysis tool, game database and pattern search tool, IGS client";
```
