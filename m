From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backlight-control-rs: init at 1.0.0
Date: Tue, 03 Dec 2024 11:36:38 +0000
Message-ID: <360810.rc1867560533@nixpkgs.nixlore.dev>
In-Reply-To: <360810.patch.2c4fa0b9cdd7@nixpkgs.nixlore.dev>
References: <360810@nixpkgs.nixlore.dev> <360810.patch.2c4fa0b9cdd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360810#discussion_r1867560533
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backlight-control-rs/package.nix b/pkgs/by-name/ba/backlight-control-rs/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    description = "Backlight control is a re-written version of backlight_control with a few key improvements";
> +    homepage = "https://github.com/DOD-101/backlight_control_rs";
> +    mainProgram = "backlight_control_rs";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +    ];
> +    maintainers = with lib.maintainers; [ dod-101 ];

```suggestion
    maintainers = with lib.maintainers; [ dod-101 ];
    platforms = lib.platforms.linux;
```

As depending on Linux sysfs
