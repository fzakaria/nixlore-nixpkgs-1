From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyhik: init at 0.3.2
Date: Tue, 11 Mar 2025 10:54:02 +0000
Message-ID: <369691.rc1988967735@nixpkgs.nixlore.dev>
In-Reply-To: <369691.patch.85f5ec38cf8b@nixpkgs.nixlore.dev>
References: <369691@nixpkgs.nixlore.dev> <369691.patch.85f5ec38cf8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369691#discussion_r1988967735
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhik/default.nix b/pkgs/development/python-modules/pyhik/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/mezz64/pyHik/releases/tag/${src.tag}";
> +    homepage = "https://github.com/mezz64/pyhik";
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ seberm ];
> +    license = licenses.mit;
> +    description = "Python module aiming to expose common API events from a Hikvision IP camera or NVR.";

```suggestion
    description = "Python module exposing common API events from a Hikvision IP camera or NVR";
```
