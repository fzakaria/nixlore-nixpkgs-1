From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salut: init at unstable-2022-12-17
Date: Sun, 05 Nov 2023 11:15:18 +0000
Message-ID: <265564.rc1382554982@nixpkgs.nixlore.dev>
In-Reply-To: <265564.patch.df5285c79c03@nixpkgs.nixlore.dev>
References: <265564@nixpkgs.nixlore.dev> <265564.patch.df5285c79c03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265564#discussion_r1382554982
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/salut/package.nix b/pkgs/by-name/sa/salut/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  buildInputs = [
> +    fontconfig
> +    libxkbcommon
> +    wayland
> +  ];
> +
> +  meta = {
> +    description = "A sleek notification daemon for Wayland";

```suggestion
    description = "Sleek notification daemon for Wayland";
```
