From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earthlyls: init at 0.5.3
Date: Tue, 29 Oct 2024 06:42:33 +0000
Message-ID: <344270.rc1820171616@nixpkgs.nixlore.dev>
In-Reply-To: <344270.patch.6e191af8081e@nixpkgs.nixlore.dev>
References: <344270@nixpkgs.nixlore.dev> <344270.patch.6e191af8081e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344270#discussion_r1820171616
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earthlyls/package.nix b/pkgs/by-name/ea/earthlyls/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Earthly language server";
> +    homepage = "https://github.com/glehmann/earthlyls";
> +    changelog = "https://github.com/glehmann/earthlyls/releases/tag/${version}";
> +    license = licenses.mit;
> +    mainProgram = "earthlyls";
> +    maintainers = with maintainers; [ paveloom ];

```suggestion
    license = lib.licenses.mit;
    mainProgram = "earthlyls";
    maintainers = with lib.maintainers; [ paveloom ];
```
