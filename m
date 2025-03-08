From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apio-udev-rules: init at 0.9.5
Date: Sat, 08 Mar 2025 11:52:30 +0000
Message-ID: <387452.rc1986063761@nixpkgs.nixlore.dev>
In-Reply-To: <387452.patch.16b7eee5f05d@nixpkgs.nixlore.dev>
References: <387452@nixpkgs.nixlore.dev> <387452.patch.16b7eee5f05d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387452#discussion_r1986063761
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apio-udev-rules/package.nix b/pkgs/by-name/ap/apio-udev-rules/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "apio udev rules list";
> +    homepage = "https://github.com/FPGAwars/apio";
> +    platforms = platforms.linux;
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ zh4ngx ];
> +  };

```suggestion
  meta = {
    description = "apio udev rules list";
    homepage = "https://github.com/FPGAwars/apio";
    platforms = lib.platforms.linux;
    license = lib.licenses.gpl2Only;
    maintainers = with lib.maintainers; [ zh4ngx ];
  };
```
