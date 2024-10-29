From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mvt: init at 2.5.4
Date: Tue, 29 Oct 2024 15:30:43 +0000
Message-ID: <350078.rc1821060461@nixpkgs.nixlore.dev>
In-Reply-To: <350078.patch.8eb50527fcff@nixpkgs.nixlore.dev>
References: <350078@nixpkgs.nixlore.dev> <350078.patch.8eb50527fcff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350078#discussion_r1821060461
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvt/package.nix b/pkgs/by-name/mv/mvt/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    pytest-mock
> +    stix2
> +  ];
> +
> +  meta = {
> +    description = "Tool to facilitate the consensual forensic analysis of Android and iOS devices";
> +    homepage = "https://docs.mvt.re/en/latest/";
> +    license = lib.licenses.unfree;

```suggestion
    # https://github.com/mvt-project/mvt/blob/main/LICENSE
    license = lib.licenses.unfree;
```
