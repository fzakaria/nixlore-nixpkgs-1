From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergiraf: init at 0.2.0
Date: Wed, 13 Nov 2024 02:14:53 +0000
Message-ID: <354870.rc1839271387@nixpkgs.nixlore.dev>
In-Reply-To: <354870.patch.bb04b708e44a@nixpkgs.nixlore.dev>
References: <354870@nixpkgs.nixlore.dev> <354870.patch.bb04b708e44a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354870#discussion_r1839271387
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mergiraf/package.nix b/pkgs/by-name/me/mergiraf/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +      "tree-sitter-yaml-0.6.1" = "sha256-gS+SjOnGl/86U9VV/y1ca7naYIe7DAOvOv++jCRLTKo=";
> +    };
> +  };
> +
> +  nativeCheckInputs = [ git ];
> +
> +  meta = {
> +    description = "A syntax-aware git merge driver for a growing collection of programming languages and file formats";

```suggestion
    description = "Syntax-aware git merge driver for a growing collection of programming languages and file formats";
```

https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

(new rule added half an year ago)
