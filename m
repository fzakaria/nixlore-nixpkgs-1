From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edfbrowser: init at 2.05
Date: Wed, 27 Dec 2023 19:10:22 +0000
Message-ID: <277155.rc1437210304@nixpkgs.nixlore.dev>
In-Reply-To: <277155.patch.4cb47feeec77@nixpkgs.nixlore.dev>
References: <277155@nixpkgs.nixlore.dev> <277155.patch.4cb47feeec77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277155#discussion_r1437210304
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/edfbrowser/default.nix b/pkgs/applications/misc/edfbrowser/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "EDF+ and BDF+ viewer and toolbox";
> +    homepage = "https://gitlab.com/Teuniz/EDFbrowser";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ziguana ];

```suggestion
    maintainers = with maintainers; [ ziguana ];
    mainProgram = "edfbrowser";
```
