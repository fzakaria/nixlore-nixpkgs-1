From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] journalist: init at 1.0.0-unstable-2024-05-28
Date: Thu, 27 Jun 2024 11:55:07 +0000
Message-ID: <318324.rc1656999449@nixpkgs.nixlore.dev>
In-Reply-To: <318324.patch.b3c4da5cdf8b@nixpkgs.nixlore.dev>
References: <318324@nixpkgs.nixlore.dev> <318324.patch.b3c4da5cdf8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318324#discussion_r1656999449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/journalist/package.nix b/pkgs/by-name/jo/journalist/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hash = "sha256-pxWBvh7j+IRvGLpQA0TEqorw7f0OZtXux5svMMqVooA=";
> +  };
> +
> +  overrideModAttrs = _oldAttrs: {
> +    postPatch = ''
> +      cp ${./go.sum} go.sum
> +    '';
> +  };

```suggestion
```
I am 50% sure that patches are imported into the vendor automatically
