From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azuki: init at 0-unstable-2021-07-02
Date: Fri, 02 Aug 2024 05:34:05 +0000
Message-ID: <325611.rc1701292775@nixpkgs.nixlore.dev>
In-Reply-To: <325611.patch.4e59adccb695@nixpkgs.nixlore.dev>
References: <325611@nixpkgs.nixlore.dev> <325611.patch.4e59adccb695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325611#discussion_r1701292775
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azuki/package.nix b/pkgs/by-name/az/azuki/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  ];
> +
> +in
> +stdenvNoCC.mkDerivation rec {
> +  pname = "azuki";
> +  version = "0-unstable-2021-07-02";
> +
> +  sourceRoot = "${pname}";

```suggestion
  sourceRoot = "azuki";
```

Using pname for values in the derivation is generally considered superfluous.

https://github.com/NixOS/nixpkgs/issues/277994
