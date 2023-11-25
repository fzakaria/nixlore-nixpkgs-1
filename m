From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haredo: init at 1.0.5
Date: Sat, 25 Nov 2023 17:27:08 +0000
Message-ID: <269767.rc1405180381@nixpkgs.nixlore.dev>
In-Reply-To: <269767.rc1405178101@nixpkgs.nixlore.dev>
References: <269767@nixpkgs.nixlore.dev> <269767.rc1405178101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269767#discussion_r1405180381
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haredo/package.nix b/pkgs/by-name/ha/haredo/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  version = "1.0.5";
> +
> +  src = fetchFromSourcehut {
> +    owner = "~autumnull";
> +    repo = "haredo";
> +    rev = finalAttrs.version;
> +    hash = "sha256-gpui5FVRw3NKyx0AB/4kqdolrl5vkDudPOgjHc/IE4U=";
> +    domain = "sr.ht";

Removed this attribute.
