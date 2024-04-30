From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt: init at v0.4.2
Date: Tue, 30 Apr 2024 14:50:17 +0000
Message-ID: <308015.rc1584964669@nixpkgs.nixlore.dev>
In-Reply-To: <308015.patch.5a92bab5eb8a@nixpkgs.nixlore.dev>
References: <308015@nixpkgs.nixlore.dev> <308015.patch.5a92bab5eb8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308015#discussion_r1584964669
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt/package.nix b/pkgs/by-name/tt/tt/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildGoModule rec{
> +    pname = "tt";
> +    version = "v0.4.2";
> +
> +    src = fetchFromGitHub {
> +      owner = "lemnos";
> +      repo = "tt";
> +      rev = "70bc8a3ba25b69a43b02698d0431136337fd209f";

```suggestion
      rev = "refs/tags/${version}";
```
