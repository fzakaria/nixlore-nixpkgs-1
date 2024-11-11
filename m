From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-variables: init at 0.2.4
Date: Mon, 11 Nov 2024 03:04:48 +0000
Message-ID: <355106.rc1835901618@nixpkgs.nixlore.dev>
In-Reply-To: <355106.patch.99adb81b63de@nixpkgs.nixlore.dev>
References: <355106@nixpkgs.nixlore.dev> <355106.patch.99adb81b63de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355106#discussion_r1835901618
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-variables/package.nix b/pkgs/by-name/md/mdbook-variables/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  cargoHash = "sha256-uw1oWIoKi6qsObI4SkEiHwEj9QoxE9jufu9O+ZKM8DI=";
> +
> +  meta = with lib; {
> +    description = "mdBook preprocessor to replace values with env variables.";
> +    mainProgram = "mdbook-variables";
> +    homepage = "https://gitlab.com/tglman/mdbook-variables";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ kraftnix ];

```suggestion
  meta = {
    description = "mdBook preprocessor to replace values with env variables";
    mainProgram = "mdbook-variables";
    homepage = "https://gitlab.com/tglman/mdbook-variables";
    license = lib.licenses.mpl20;
    maintainers = with lib.maintainers; [ kraftnix ];
```
