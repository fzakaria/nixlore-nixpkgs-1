From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backlight-control-rs: init at 1.0.0
Date: Tue, 03 Dec 2024 11:38:54 +0000
Message-ID: <360810.rc1867563333@nixpkgs.nixlore.dev>
In-Reply-To: <360810.patch.2c4fa0b9cdd7@nixpkgs.nixlore.dev>
References: <360810@nixpkgs.nixlore.dev> <360810.patch.2c4fa0b9cdd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360810#discussion_r1867563333
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backlight-control-rs/package.nix b/pkgs/by-name/ba/backlight-control-rs/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    substituteInPlace 90-backlight.rules --replace-fail /bin ${coreutils}/bin
> +
> +    mkdir -p $out/lib/udev/rules.d
> +    ${coreutils}/bin/cp ./90-backlight.rules $out/lib/udev/rules.d
> +  '';
> +
> +  meta = {
> +    description = "Backlight control is a re-written version of backlight_control with a few key improvements";

```suggestion
    description = "Re-written version of backlight_control with a few key improvements";
```
