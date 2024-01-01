From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dc3dd: init at 7.3.1
Date: Mon, 01 Jan 2024 09:27:59 +0000
Message-ID: <277966.rc1438992715@nixpkgs.nixlore.dev>
In-Reply-To: <277966.patch.98b95224c810@nixpkgs.nixlore.dev>
References: <277966@nixpkgs.nixlore.dev> <277966.patch.98b95224c810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277966#discussion_r1438992715
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dc3dd/package.nix b/pkgs/by-name/dc/dc3dd/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A patched version of dd that includes a number of features useful for computer forensics";
> +    mainProgram = "dc3dd";
> +    homepage = "http://sourceforge.net/projects/dc3dd";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = with platforms; linux;
> +    license = licenses.gpl2;

According to the [file header](https://sourceforge.net/p/dc3dd/code/HEAD/tree/src/dc3dd.c#l6) is the license `GPL3+`.

```suggestion
    license = licenses.gpl3Plus;
```
