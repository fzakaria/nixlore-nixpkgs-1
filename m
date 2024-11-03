From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbsdgames: init at 5-unstable-2023-03-13
Date: Sun, 03 Nov 2024 20:43:53 +0000
Message-ID: <340530.rc1827062850@nixpkgs.nixlore.dev>
In-Reply-To: <340530.patch.deff7c8eef49@nixpkgs.nixlore.dev>
References: <340530@nixpkgs.nixlore.dev> <340530.patch.deff7c8eef49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340530#discussion_r1827062850
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbsdgames/package.nix b/pkgs/by-name/nb/nbsdgames/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A package of 18 text-based modern games";
> +    homepage = "https://github.com/abakh/nbsdgames";
> +    license = licenses.cc0;
> +    maintainers = with maintainers; [ sarcasticadmin ];
> +    mainProgram = "nbsdgames";
> +    platforms = platforms.all;

```suggestion
  meta = {
    description = "A package of 18 text-based modern games";
    homepage = "https://github.com/abakh/nbsdgames";
    license = lib.licenses.cc0;
    maintainers = with lib.maintainers; [ sarcasticadmin ];
    mainProgram = "nbsdgames";
    platforms = lib.platforms.all;
```
