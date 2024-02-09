From: "milas" <milas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_25: init at 25.0.3
Date: Fri, 09 Feb 2024 04:44:38 +0000
Message-ID: <278607.rc1483854128@nixpkgs.nixlore.dev>
In-Reply-To: <278607.patch.f633463751ac@nixpkgs.nixlore.dev>
References: <278607@nixpkgs.nixlore.dev> <278607.patch.f633463751ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278607#discussion_r1483854128
X-GitHub-Login: milas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -306,4 +306,18 @@ rec {
> [...]
>    };
> +
> +  docker_25 = callPackage dockerGen rec {
> +    version = "25.0.2";
> +    cliRev = "v${version}";
> +    cliHash = "sha256-tzPuehqV1iK9F2Hc3XigxctHEWzal0BoO7Qf8FOdX8Y=";
> +    mobyRev = "v${version}";
> +    mobyHash = "sha256-Q3he5WuybWQ9ScTPbZYbKk6KXN9PWUT7zFI2OFdnfSw=";

```suggestion
    version = "25.0.3";
    cliRev = "v${version}";
    cliHash = "sha256-Jvb0plV1O/UzrcpzN4zH5OulmTVF+p9UQQQ9xqkiObQ=";
    mobyRev = "v${version}";
    mobyHash = "sha256-cDlRVdQNzH/X2SJUYHK1QLUHlKQtSyRYCVbz3wPx1ZM=";
```
