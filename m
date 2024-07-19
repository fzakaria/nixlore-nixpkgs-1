From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npkill: init at 0.12.2
Date: Fri, 19 Jul 2024 11:00:42 +0000
Message-ID: <326387.rc1684211416@nixpkgs.nixlore.dev>
In-Reply-To: <326387.patch.beffd3840113@nixpkgs.nixlore.dev>
References: <326387@nixpkgs.nixlore.dev> <326387.patch.beffd3840113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326387#discussion_r1684211416
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npkill/package.nix b/pkgs/by-name/np/npkill/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-3ggcr0KxWbO5mHRgtB5rzGYQvpDoiy9EyRS0O+9MJEI=";
> +
> +  strictDeps = true;
> +
> +  meta = {
> +    description = "Tool to easily find and remove old and heavy node_modules folders";

```suggestion
    description = "Easily find and remove old and heavy node_modules folders";
```
