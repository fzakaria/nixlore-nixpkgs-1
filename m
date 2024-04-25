From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] missidentify: init at 1.0
Date: Thu, 25 Apr 2024 05:55:14 +0000
Message-ID: <289535.rc1578907989@nixpkgs.nixlore.dev>
In-Reply-To: <289535.patch.265c3d737ebb@nixpkgs.nixlore.dev>
References: <289535@nixpkgs.nixlore.dev> <289535.patch.265c3d737ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289535#discussion_r1578907989
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/missidentify/package.nix b/pkgs/by-name/mi/missidentify/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Find Win32 applications";
> +    mainProgram = "missidentify";
> +    homepage = "https://missidentify.sourceforge.net";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.unix;
> +    license = licenses.gpl2Plus;

```suggestion
    license = licenses.gpl2Only;
```
