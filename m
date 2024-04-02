From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-f: init at 1.1.5
Date: Tue, 02 Apr 2024 10:50:56 +0000
Message-ID: <299555.rc1547616689@nixpkgs.nixlore.dev>
In-Reply-To: <299555.patch.b4f96d2b981a@nixpkgs.nixlore.dev>
References: <299555@nixpkgs.nixlore.dev> <299555.patch.b4f96d2b981a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299555#discussion_r1547616689
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-f/package.nix b/pkgs/by-name/gh/gh-f/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    wrapProgram "$out/bin/gh-f" --prefix PATH: "${lib.makeBinPath [fzf bat coreutils]}"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/gennaro-tedesco/gh-f";
> +    description = "GitHub CLI ultimate FZF extension";
> +    maintainers = with maintainers; [ loicreynier ];
> +    license = licenses.unlicense;

```suggestion
    license = licenses.unlicense;
    mainProgran = "gh-f";
    platforms = platforms.all;
```
