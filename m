From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqruff: init at 0.11.0
Date: Wed, 07 Aug 2024 16:35:52 +0000
Message-ID: <332976.rc1707410223@nixpkgs.nixlore.dev>
In-Reply-To: <332976.patch.8c98ec9aab22@nixpkgs.nixlore.dev>
References: <332976@nixpkgs.nixlore.dev> <332976.patch.8c98ec9aab22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332976#discussion_r1707410223
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqruff/package.nix b/pkgs/by-name/sq/sqruff/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Fast SQL formatter/linter";
> +    license = licenses.asl20;
> +    mainProgram = "sqruff";
> +    maintainers = with maintainers; [ cafkafk ];
> +    platforms = platforms.linux;

According to the PR description shouldn't this be the following?
```suggestion
    platforms = ["x86_64-linux"];
```
