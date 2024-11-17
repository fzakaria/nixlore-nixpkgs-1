From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licensed: init at 5.0.0
Date: Sun, 17 Nov 2024 17:42:14 +0000
Message-ID: <304022.rc1845547308@nixpkgs.nixlore.dev>
In-Reply-To: <304022.patch.4689b8cd078d@nixpkgs.nixlore.dev>
References: <304022@nixpkgs.nixlore.dev> <304022.patch.4689b8cd078d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304022#discussion_r1845547308
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/licensed/package.nix b/pkgs/by-name/li/licensed/package.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  passthru.updateScript = bundlerUpdateScript "licensed";
> +
> +  meta = {
> +    description = "A Ruby gem to cache and verify the licenses of dependencies";
> +    homepage = "https://github.com/github/licensed";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.jcaesar ];

```suggestion
    maintainers = [ lib.maintainers.jcaesar ];
    platforms = lib.platforms.linux;
```
