From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonschema: init at 5.3.1
Date: Sat, 27 Apr 2024 16:14:54 +0000
Message-ID: <306835.rc1581853557@nixpkgs.nixlore.dev>
In-Reply-To: <306835.patch.2d1ac1a64b4c@nixpkgs.nixlore.dev>
References: <306835@nixpkgs.nixlore.dev> <306835.patch.2d1ac1a64b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306835#discussion_r1581853557
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsonschema/package.nix b/pkgs/by-name/js/jsonschema/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = with lib; {
> +    description = "json-schema compilation and validation";

```suggestion
    description = "JSON schema compilation and validation";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
* `meta.description` must: 
  * Be capitalized.
