From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-react: init at 0.15.0
Date: Wed, 04 Dec 2024 16:13:35 +0000
Message-ID: <361483.rc1869873234@nixpkgs.nixlore.dev>
In-Reply-To: <361483.patch.4f8eb8d6b372@nixpkgs.nixlore.dev>
References: <361483@nixpkgs.nixlore.dev> <361483.patch.4f8eb8d6b372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361483#discussion_r1869873234
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/reason-react/default.nix b/pkgs/development/ocaml-modules/reason-react/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  reason,
> +  reason-react-ppx,
> +}:
> +
> +buildDunePackage {
> +  pname = "reason-react";
> +  inherit (reason-react-ppx) version;
> +  inherit (reason-react-ppx) minimalOCamlVersion;

```suggestion
```

This line does not make sense.
