From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soteria: init at 0.1.0
Date: Thu, 05 Sep 2024 05:52:42 +0000
Message-ID: <330682.rc1744842110@nixpkgs.nixlore.dev>
In-Reply-To: <330682.patch.a41fd020a691@nixpkgs.nixlore.dev>
References: <330682@nixpkgs.nixlore.dev> <330682.patch.a41fd020a691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330682#discussion_r1744842110
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soteria/package.nix b/pkgs/by-name/so/soteria/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    description = "Polkit authentication agent written in GTK designed to be used with any desktop environment";
> +    homepage = "https://github.com/ImVaskel/soteria";
> +    license = lib.licenses.asl20;
> +    mainProgram = "soteria";
> +    maintainers = with lib.maintainers; [
> +      NotAShelf
> +      lychee
> +    ];

```suggestion
    ];
    inherit (polkit.meta) platforms;
```
