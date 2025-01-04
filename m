From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lipo-go: init at 0.9.3
Date: Sat, 04 Jan 2025 22:27:32 +0000
Message-ID: <368367.rc1903161506@nixpkgs.nixlore.dev>
In-Reply-To: <368367.patch.b0e9942d0947@nixpkgs.nixlore.dev>
References: <368367@nixpkgs.nixlore.dev> <368367.patch.b0e9942d0947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368367#discussion_r1903161506
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lipo-go/package.nix b/pkgs/by-name/li/lipo-go/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    package = lipo-go;
> +    command = "lipo -version";
> +    version = "${version}/${CI_COMMIT_SHORT_SHA}";
> +  };
> +  meta = {
> +    description = "Designed to be compatible with macOS lipo, written in golang.";
> +    homepage = "https://github.com/konoui/lipo";
> +    license = lib.licenses.mit;

```suggestion
    homepage = "https://github.com/konoui/lipo";
    changelog = "https://github.com/konoui/lipo/releases/tag/v${version}";
    license = lib.licenses.mit;
```
