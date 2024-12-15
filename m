From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] responsively-app: init at 1.15.0
Date: Sun, 15 Dec 2024 16:17:47 +0000
Message-ID: <307444.rc1885754317@nixpkgs.nixlore.dev>
In-Reply-To: <307444@nixpkgs.nixlore.dev>
References: <307444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307444#discussion_r1885754317
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/responsively-desktop/package.nix b/pkgs/by-name/re/responsively-desktop/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    substituteInPlace $out/share/applications/responsivelyapp.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'
> +  '';
> +
> +  meta = {
> +    description = "Modified web browser that helps in responsive web development";
> +    mainProgram = "responsively-desktop";
> +    homepage = "https://responsively.app/";

Please add changelog:

```suggestion
    homepage = "https://responsively.app/";
    changelog = "https://github.com/responsively-org/responsively-app/releases/tag/v${version}";
```
