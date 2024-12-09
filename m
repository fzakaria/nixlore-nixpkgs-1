From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2024.11.1
Date: Mon, 09 Dec 2024 23:19:16 +0000
Message-ID: <363469.rc1876897648@nixpkgs.nixlore.dev>
In-Reply-To: <363469.patch.4f94109ed469@nixpkgs.nixlore.dev>
References: <363469@nixpkgs.nixlore.dev> <363469.patch.4f94109ed469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363469#discussion_r1876897648
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
> @@ -1,77 +1,82 @@
> [...]
>      homepage = "https://github.com/NickvisionApps/Parabolic";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ ewuuwe ];
> -    mainProgram = "NickvisionTubeConverter.GNOME";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [
> +      ewuuwe
> +      normalcea

```suggestion
      normalcea
      getchoo
```
Feel free to add me as well
