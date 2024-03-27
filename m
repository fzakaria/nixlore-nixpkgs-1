From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antares: init at 0.7.22
Date: Wed, 27 Mar 2024 22:44:59 +0000
Message-ID: <299465.rc1542124466@nixpkgs.nixlore.dev>
In-Reply-To: <299465.patch.c4e06020b4a4@nixpkgs.nixlore.dev>
References: <299465@nixpkgs.nixlore.dev> <299465.patch.c4e06020b4a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299465#discussion_r1542124466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antares/package.nix b/pkgs/by-name/an/antares/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    electron
> +  ];
> +
> +  buildInputs = [ nodejs ];
> +
> +# Compile it since it uses Typescript

```suggestion
  # Compile it since it uses Typescript
```
