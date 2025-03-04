From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tytools: 0.9.8 -> 0.9.9
Date: Tue, 04 Mar 2025 11:45:10 +0000
Message-ID: <385393.rc1979266381@nixpkgs.nixlore.dev>
In-Reply-To: <385393.patch.c14ca4ae7f94@nixpkgs.nixlore.dev>
References: <385393@nixpkgs.nixlore.dev> <385393.patch.c14ca4ae7f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385393#discussion_r1979266381
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/tytools/default.nix b/pkgs/development/embedded/tytools/default.nix
> @@ -5,29 +5,45 @@
> [...]
> +    cp bin/Fast/tyuploader $out/bin/
> +    cp bin/Fast/tycmd $out/bin/
> +    cp bin/Fast/tycommander $out/bin/
> +    cp src/tytools/tycommander/tycommander_linux.desktop $out/share/applications/tycommander.desktop
> +    cp src/tytools/tyuploader/tyuploader_linux.desktop $out/share/applications/tyuploader.desktop
> +  '';
> +
>    meta = with lib; {

```suggestion
  meta = {
```
