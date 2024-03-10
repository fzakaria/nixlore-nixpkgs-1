From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aprx: init at 2.9.1-unstable-2021-09-21
Date: Sun, 10 Mar 2024 10:13:03 +0000
Message-ID: <293890.rc1518811676@nixpkgs.nixlore.dev>
In-Reply-To: <293890.patch.d2ccd0b5be5e@nixpkgs.nixlore.dev>
References: <293890@nixpkgs.nixlore.dev> <293890.patch.d2ccd0b5be5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293890#discussion_r1518811676
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aprx/package.nix b/pkgs/by-name/ap/aprx/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A multitalented APRS i-gate / digipeater";
> +    homepage = "http://thelifeofkenneth.com/aprx";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ sarcasticadmin ];
> +    mainProgram = "aprx";
> +    platforms = platforms.linux;

```suggestion
    platforms = platforms.unix;
```
Darwin build is OK as well.
