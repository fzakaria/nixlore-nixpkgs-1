From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gensort: init at 1.5
Date: Wed, 14 Aug 2024 17:45:29 +0000
Message-ID: <333774.rc1717334240@nixpkgs.nixlore.dev>
In-Reply-To: <333774.patch.24111b41c55b@nixpkgs.nixlore.dev>
References: <333774@nixpkgs.nixlore.dev> <333774.patch.24111b41c55b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333774#discussion_r1717334240
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gensort/package.nix b/pkgs/by-name/ge/gensort/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    sha256 = "sha256-f3VzeD2CmM7z3Uqh24IlyRTeGgz+0oOWXqILaYOKZ60=";
> +  };
> +
> +  phases = [
> +    "unpackPhase"
> +    "installPhase"
> +  ];
> +

```suggestion
```
No need to declare these explicitly
