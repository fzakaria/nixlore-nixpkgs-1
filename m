From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] zoho-mail: init at 1.6.5
Date: Thu, 06 Mar 2025 12:39:55 +0000
Message-ID: <381390.rc1983284788@nixpkgs.nixlore.dev>
In-Reply-To: <381390.patch.919dbe19f4f3@nixpkgs.nixlore.dev>
References: <381390@nixpkgs.nixlore.dev> <381390.patch.919dbe19f4f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381390#discussion_r1983284788
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  src = fetchurl {
> +    url = "https://downloads.zohocdn.com/zmail-desktop/linux/zoho-mail-desktop-lite-installer-x64-v${version}.deb";
> +    hash = "sha256-03jahxpn4lf7i8923v2wr3zahp7cw1s0l9ikivxbfxgighyabpa6";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    wrapGAppsHook

```suggestion
    wrapGAppsHook3
```
