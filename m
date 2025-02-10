From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owntone: init at 28.11
Date: Mon, 10 Feb 2025 18:50:42 +0000
Message-ID: <380701.rc1949700879@nixpkgs.nixlore.dev>
In-Reply-To: <380701.patch.5501f91084e2@nixpkgs.nixlore.dev>
References: <380701@nixpkgs.nixlore.dev> <380701.patch.5501f91084e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380701#discussion_r1949700879
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owntone/package.nix b/pkgs/by-name/ow/owntone/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  meta = {
> +    description = "OwnTone is a media server that lets you play audio sources to AirPlay and Chromecast receivers.";
> +    homepage = "https://github.com/owntone/owntone-server";
> +    downloadPage = "https://github.com/owntone/owntone-server/releases/tag/${finalAttrs.version}";
> +    changelog = "https://github.com/owntone/owntone-server/releases/tag/${finalAttrs.version}";
> +    mainProgram = "owntone";
> +    license = lib.licenses.gpl2;

```suggestion
    license = lib.licenses.gpl2Plus;
```
