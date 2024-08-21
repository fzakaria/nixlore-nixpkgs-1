From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcursor-pro: init at 2.0.2
Date: Wed, 21 Aug 2024 00:38:30 +0000
Message-ID: <335188.rc1724136659@nixpkgs.nixlore.dev>
In-Reply-To: <335188.patch.4807bfbff5c4@nixpkgs.nixlore.dev>
References: <335188@nixpkgs.nixlore.dev> <335188.patch.4807bfbff5c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335188#discussion_r1724136659
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcursor-pro/package.nix b/pkgs/by-name/xc/xcursor-pro/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    description = "Modern XCursors";
> +    license = licenses.gpl3;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [
> +      lactose
> +      midirhee12
> +    ];
> +  };

```suggestion
  meta = {
    homepage = "https://github.com/ful1e5/XCursor-pro";
    description = "Modern XCursors";
    license = lib.licenses.gpl3;
    platforms = platforms.unix;
    maintainers = with lib.maintainers; [
      lactose
      midirhee12
    ];
  };
```

`meta = with lib; ...` is an anti-pattern.
