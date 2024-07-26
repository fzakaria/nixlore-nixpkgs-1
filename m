From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eg25-manager: init at 0.4.6
Date: Fri, 26 Jul 2024 20:30:29 +0000
Message-ID: <330260.rc1693579936@nixpkgs.nixlore.dev>
In-Reply-To: <330260.patch.38653c5be271@nixpkgs.nixlore.dev>
References: <330260@nixpkgs.nixlore.dev> <330260.patch.38653c5be271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330260#discussion_r1693579936
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eg/eg25-manager/package.nix b/pkgs/by-name/eg/eg25-manager/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  meta = with lib; {
> +    description = "Manager daemon for the Quectel EG25 mobile broadband modem found on the Pine64 PinePhone and PinePhone Pro";
> +    homepage = "https://gitlab.com/mobian1/eg25-manager";
> +    changelog = "https://gitlab.com/mobian1/eg25-manager/-/tags/${version}";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    mainProgram = "eg25-manager";
> +    maintainers = with maintainers; [ Luflosi ];

```suggestion
    license = lib.licenses.gpl3Plus;
    mainProgram = "eg25-manager";
    maintainers = with lib.maintainers; [ Luflosi ];
    platforms = lib.platforms.linux;
```
