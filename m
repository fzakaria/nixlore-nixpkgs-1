From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] walker: init at 0.0.68
Date: Tue, 02 Apr 2024 16:04:18 +0000
Message-ID: <296165.rc1548165353@nixpkgs.nixlore.dev>
In-Reply-To: <296165.patch.b1d099549760@nixpkgs.nixlore.dev>
References: <296165@nixpkgs.nixlore.dev> <296165.patch.b1d099549760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296165#discussion_r1548165353
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/walker/package.nix b/pkgs/by-name/wa/walker/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-zDntJ695k8dbwyFXbg9PapWD335MHrWbep1xxzXNIL4=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    gobject-introspection
> +    wrapGAppsHook

```suggestion
    wrapGAppsHook4
```
