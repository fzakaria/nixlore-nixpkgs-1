From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkradiant: init at 3.9.0
Date: Sat, 14 Dec 2024 22:10:32 +0000
Message-ID: <358833.rc1885404738@nixpkgs.nixlore.dev>
In-Reply-To: <358833.patch.8999c8edd855@nixpkgs.nixlore.dev>
References: <358833@nixpkgs.nixlore.dev> <358833.patch.8999c8edd855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358833#discussion_r1885404738
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/darkradiant/package.nix b/pkgs/by-name/da/darkradiant/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    hash = "sha256-y0VzTnHobW36/25/nTV49OKnUMpnsjImioMdNKoTyYA=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    asciidoctor
> +    wrapGAppsHook3

```suggestion
    wrapGAppsHook3
    wxGTK32
```
