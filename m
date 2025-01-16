From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Thu, 16 Jan 2025 14:16:19 +0000
Message-ID: <361155.rc1918637793@nixpkgs.nixlore.dev>
In-Reply-To: <361155@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#discussion_r1918637793
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyppmd/default.nix b/pkgs/development/python-modules/pyppmd/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    homepage = "https://codeberg.org/miurahr/pyppmd";
> +    description = "provides classes and functions for compressing and decompressing text data, using PPM compression algorithm which has several variations of implementations";

```suggestion
    description = "Implementation of the PPM compression algorithm";
```
