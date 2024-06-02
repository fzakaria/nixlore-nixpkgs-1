From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopamine: init at 3.0.0-preview.26
Date: Sun, 02 Jun 2024 15:14:24 +0000
Message-ID: <315465.rc1623481038@nixpkgs.nixlore.dev>
In-Reply-To: <315465.patch.4cb753500b85@nixpkgs.nixlore.dev>
References: <315465@nixpkgs.nixlore.dev> <315465.patch.4cb753500b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315465#discussion_r1623481038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dopamine/package.nix b/pkgs/by-name/do/dopamine/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  appimageTools,
> +}:
> +appimageTools.wrapType2 rec {
> +  pname = "dopamine";
> +  version = "3.0.0-preview.25";
> +
> +  src = fetchurl {
> +    url = "https://github.com/digimezzo/dopamine/releases/download/v3.0.0-preview.25/Dopamine-3.0.0-preview.25.AppImage";

```suggestion
    url = "https://github.com/digimezzo/dopamine/releases/download/v${version}/Dopamine-${version}.AppImage";
```
