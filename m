From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recuperabit: init at 1.1.6-unstable-2025-03-02
Date: Fri, 30 May 2025 15:52:44 +0000
Message-ID: <412370.rc2116174772@nixpkgs.nixlore.dev>
In-Reply-To: <412370.patch.009821d6b2d0@nixpkgs.nixlore.dev>
References: <412370@nixpkgs.nixlore.dev> <412370.patch.009821d6b2d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412370#discussion_r2116174772
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recuperabit/package.nix b/pkgs/by-name/re/recuperabit/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    cp -r $src/* $out/lib/python${python3.pythonVersion}/site-packages/
> +    ln -s $out/lib/python${python3.pythonVersion}/site-packages/main.py $out/bin/recuperabit
> +    chmod +x $out/bin/recuperabit
> +  '';
> +
> +  meta = {
> +    description = "A tool for forensic file system reconstruction.";
> +    homepage = "https://github.com/Lazza/RecuperaBit";

>Add [timeliner](https://github.com/airbus-cert/timeliner). A rewrite of mactime, a bodyfile reader. A Forensics time tracking tool for Mac OS X.

The diff doesn't seem to match the description.
