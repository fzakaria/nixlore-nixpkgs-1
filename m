From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatd: init at 1.1.0
Date: Sat, 24 Feb 2024 15:31:31 +0000
Message-ID: <291039.rc1501589765@nixpkgs.nixlore.dev>
In-Reply-To: <291039.patch.b0e43542f673@nixpkgs.nixlore.dev>
References: <291039@nixpkgs.nixlore.dev> <291039.patch.b0e43542f673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291039#discussion_r1501589765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatd/package.nix b/pkgs/by-name/ch/chatd/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  dontNpmBuild = true;
> +
> +  npmFlags = [ "--ignore-scripts" ];
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    electron

```suggestion
```
that is probably just unused in PATH
