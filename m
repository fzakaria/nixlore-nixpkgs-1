From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/streamcontroller: init, streamcontroller: init at 1.5.0-beta.6-unstable-2024-08-13, pythonPackages.usb-monitor: init at 1.21
Date: Wed, 21 Aug 2024 08:41:42 +0000
Message-ID: <335545.rc1724671989@nixpkgs.nixlore.dev>
In-Reply-To: <335545.rc1723156155@nixpkgs.nixlore.dev>
References: <335545@nixpkgs.nixlore.dev> <335545.rc1723156155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335545#discussion_r1724671989
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/streamcontroller/package.nix b/pkgs/by-name/st/streamcontroller/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +    mkdir -p $out/bin/
> +
> +    cat << EOF > $out/bin/streamcontroller
> +    #!/usr/bin/env bash
> +
> +    # Note that the implementation of main.py assumes
> +    # working directory to be at the root of the project's source code
> +    cd ${src}

Done. copied to `$out`. I guess copy the whole directory is probably fine as it eventually get cleaned up?
