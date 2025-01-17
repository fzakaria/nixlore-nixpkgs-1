From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Fri, 17 Jan 2025 09:01:01 +0000
Message-ID: <274052.rc1919775319@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1919775319
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    tests = {
> +      inherit (nixosTests) draupnir;
> +    };
> +    updateScript = ./update.sh;
> +  };
> +
> +  meta = with lib; {
> +    description = "A moderation tool for Matrix";

```suggestion
    description = "Automated moderation tool for Matrix";
```
