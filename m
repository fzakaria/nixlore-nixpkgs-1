From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: init at 10.0.1
Date: Wed, 26 Feb 2025 19:19:24 +0000
Message-ID: <384740.rc1972245479@nixpkgs.nixlore.dev>
In-Reply-To: <384740.patch.d6521f550362@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev> <384740.patch.d6521f550362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740#discussion_r1972245479
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    description = "3D room planning software";
> +    longDescription = ''
> +      Room Arranger is 3D room / apartment / floor planner with simple user interface.
> +      Free for 30 days. Updates are free.
> +    '';
> +    homepage = "https://www.roomarranger.com/";
> +    license = lib.licenses.unfree;
> +    platforms = lib.platforms.linux;

This package won't work on `aarch64-linux` or other architectures, right?

```suggestion
    platforms = ["x86_64-linux"];
```
