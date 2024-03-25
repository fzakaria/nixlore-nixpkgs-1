From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epub-thumbnailer: init at unstable-2024-03-16
Date: Mon, 25 Mar 2024 07:53:35 +0000
Message-ID: <298771.rc1537167852@nixpkgs.nixlore.dev>
In-Reply-To: <298771.patch.8a085eb56fd0@nixpkgs.nixlore.dev>
References: <298771@nixpkgs.nixlore.dev> <298771.patch.8a085eb56fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298771#discussion_r1537167852
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epub-thumbnailer/package.nix b/pkgs/by-name/ep/epub-thumbnailer/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mv $out/bin/epub-thumbnailer.py $out/bin/epub-thumbnailer
> +  '';
> +
> +  meta = with lib; {
> +    description = "Script to extract the cover of an epub book and create a thumbnail for it";
> +    homepage = "https://github.com/marianosimone/epub-thumbnailer";
> +    # No license yet (https://github.com/marianosimone/epub-thumbnailer/issues/45)
> +    license = licenses.unfree;

License is gpl3Plus found  in the header of [epub-thumnailer.py](https://github.com/marianosimone/epub-thumbnailer/blob/master/src/epub-thumbnailer.py)

```suggestion
    license = licenses.gpl3Plus;
```

There is also a mit license listed in the pyproject.toml
