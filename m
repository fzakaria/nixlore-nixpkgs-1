From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melos: init at 6.2.0
Date: Sat, 17 Aug 2024 06:58:06 +0000
Message-ID: <334461.rc1720681859@nixpkgs.nixlore.dev>
In-Reply-To: <334461.patch.66f239ad8fba@nixpkgs.nixlore.dev>
References: <334461@nixpkgs.nixlore.dev> <334461.patch.66f239ad8fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334461#discussion_r1720681859
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/melos/package.nix b/pkgs/by-name/me/melos/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  patches = [ ./add-generic-main.patch ];
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/invertase/melos";
> +    description = "🌋 A tool for managing Dart projects with multiple packages. With IntelliJ and Vscode IDE support. Supports automated versioning, changelogs & publishing via Conventional Commits. ";

```suggestion
    description = "A tool for managing Dart projects with multiple packages. With IntelliJ and Vscode IDE support. Supports automated versioning, changelogs & publishing via Conventional Commits. ";
```
