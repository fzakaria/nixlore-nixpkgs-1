From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-vertical-canvas: 1.4.9 -> 1.4.10
Date: Sun, 17 Nov 2024 19:44:29 +0000
Message-ID: <356279.rc1845603566@nixpkgs.nixlore.dev>
In-Reply-To: <356279.patch.0881b8ac56b1@nixpkgs.nixlore.dev>
References: <356279@nixpkgs.nixlore.dev> <356279.patch.0881b8ac56b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356279#discussion_r1845603566
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
> @@ -1,28 +1,35 @@
> [...]
> +  version = "1.4.10";
>  
>    src = fetchFromGitHub {
>      owner = "Aitum";
>      repo = "obs-vertical-canvas";
>      rev = version;
> -    sha256 = "sha256-DFSwcN7XadHa1SGEHUdtRqPJMtS23y4dU4e/F8QmUUo=";
> +    sha256 = "sha256-0XfJ8q8n2ANO0oDtLZhZjRunZ5S1EouQ6Ak/pxEQYOQ=";

```suggestion
    hash = "sha256-0XfJ8q8n2ANO0oDtLZhZjRunZ5S1EouQ6Ak/pxEQYOQ=";
```
