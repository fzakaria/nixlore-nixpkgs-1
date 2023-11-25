From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haredo: init at 1.0.5
Date: Sat, 25 Nov 2023 17:18:21 +0000
Message-ID: <269767.rc1405178101@nixpkgs.nixlore.dev>
In-Reply-To: <269767.patch.68fee72c5201@nixpkgs.nixlore.dev>
References: <269767@nixpkgs.nixlore.dev> <269767.patch.68fee72c5201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269767#discussion_r1405178101
X-GitHub-Login: sikmir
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

```suggestion
```
That's default.
