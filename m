From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ascii-draw: init at 0.3.0
Date: Sat, 30 Mar 2024 09:04:37 +0000
Message-ID: <300045.rc1545244243@nixpkgs.nixlore.dev>
In-Reply-To: <300045.rc1544921630@nixpkgs.nixlore.dev>
References: <300045@nixpkgs.nixlore.dev> <300045.rc1544921630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300045#discussion_r1545244243
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ascii-draw/package.nix b/pkgs/by-name/as/ascii-draw/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  };
> +
> +  # Silently fail autosaving to flatpak directory
> +  # Autosaving won't work, but program runs normally otherwise
> +  # https://github.com/Nokse22/ascii-draw/issues/31
> +  postPatch = ''
> +    substituteInPlace src/window.py \
> +      --replace-fail "/var/data" ""

I'd admit I'm dumb

```
=> ls /
bin  boot  dev  etc  home  lib  lib64  nix  palettes  proc  root  run  srv  sys  tmp  usr  var
```
