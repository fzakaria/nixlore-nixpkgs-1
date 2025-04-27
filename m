From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chasemapper: init at 1.5.3
Date: Sun, 27 Apr 2025 19:09:52 +0000
Message-ID: <400088.rc2062701472@nixpkgs.nixlore.dev>
In-Reply-To: <400088.rc2062699836@nixpkgs.nixlore.dev>
References: <400088@nixpkgs.nixlore.dev> <400088.rc2062699836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400088#discussion_r2062701472
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chasemapper/package.nix b/pkgs/by-name/ch/chasemapper/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    mkdir -p $out/bin
> +    cp horusmapper.py $out/
> +    cp -r chasemapper $out/
> +    cp -r static $out/
> +    cp -r templates $out/
> +    chmod +x $out/horusmapper.py
> +    echo $out/horusmapper.py '"$@"' > $out/bin/chasemapper
> +    chmod +x $out/bin/chasemapper

Please mark all the feedback of this PR as resolved when you think they are resolved.
