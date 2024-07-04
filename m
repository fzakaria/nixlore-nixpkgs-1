From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinokio: init at 1.3.4
Date: Thu, 04 Jul 2024 04:39:41 +0000
Message-ID: <323643.rc1665106073@nixpkgs.nixlore.dev>
In-Reply-To: <323643.patch.0080e2b77e9f@nixpkgs.nixlore.dev>
References: <323643@nixpkgs.nixlore.dev> <323643.patch.0080e2b77e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323643#discussion_r1665106073
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinokio/package.nix b/pkgs/by-name/pi/pinokio/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    };
> +  }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
> +
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +
> +  meta = with lib;{
> +    homepage = "https://pinokio.computer";
> +    description = "pinokio is a browser that lets you install, run, and programmatically control ANY application, automatically";

```suggestion
    description = "Browser to install, run, and programmatically control ANY application automatically";
```
