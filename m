From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-manager: init at 1.5.2
Date: Tue, 14 Jan 2025 19:28:25 +0000
Message-ID: <372403.rc1915490048@nixpkgs.nixlore.dev>
In-Reply-To: <372403.patch.b712cb147338@nixpkgs.nixlore.dev>
References: <372403@nixpkgs.nixlore.dev> <372403.patch.b712cb147338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372403#discussion_r1915490048
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bs-manager/package.nix b/pkgs/by-name/bs/bs-manager/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +    openssl.dev
> +    wrapGAppsHook3
> +  ];
> +
> +  buildInputs = [
> +    dpkg
> +    ffmpeg
> +    openssl.dev

```suggestion
    ffmpeg
    openssl
```
.dev is the default.
Also I don't really understand why gtk3 mesa etc. are in nativeBuildInputs. They are runtime dependencies, right?
