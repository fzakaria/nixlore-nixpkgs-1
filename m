From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Mon, 09 Dec 2024 22:01:07 +0000
Message-ID: <345554.rc1876824700@nixpkgs.nixlore.dev>
In-Reply-To: <345554.patch.0d8676b6a426@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.patch.0d8676b6a426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1876824700
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    inherit runtimeDeps;
> +  };
> +
> +  meta = {
> +    description = "Extract files from any kind of container formats";
> +    homepage = "https://unblob.org";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ vlaci ];

Also adding platform would be nice
```suggestion
    mainProgram = "unblob";
    maintainers = with lib.maintainers; [ vlaci ];
```
