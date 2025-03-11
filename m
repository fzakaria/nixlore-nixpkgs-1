From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ilia: init at 3.1
Date: Tue, 11 Mar 2025 06:53:43 +0000
Message-ID: <380024.rc1988519201@nixpkgs.nixlore.dev>
In-Reply-To: <380024.patch.e86827c89f44@nixpkgs.nixlore.dev>
References: <380024@nixpkgs.nixlore.dev> <380024.patch.e86827c89f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380024#discussion_r1988519201
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/ilia/package.nix b/pkgs/by-name/il/ilia/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  postInstall = ''
> +    glib-compile-schemas --targetdir=$out/share/glib-2.0/schemas $src/data
> +    makeWrapper $out/share/ilia $out/bin/ilia --set GSETTINGS_SCHEMA_DIR $out/share/gsettings-schemas/ilia-3.1/glib-2.0/schemas
> +  '';
> +
> +  meta = {
> +    description = "A GTK-based Desktop Executor";

```suggestion
    description = "GTK-based Desktop Executor";
```
