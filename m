From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basilk: init at 0.2.0
Date: Thu, 24 Oct 2024 09:19:25 +0000
Message-ID: <350812.rc1814611989@nixpkgs.nixlore.dev>
In-Reply-To: <350812.patch.aa1cc643da0c@nixpkgs.nixlore.dev>
References: <350812@nixpkgs.nixlore.dev> <350812.patch.aa1cc643da0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350812#discussion_r1814611989
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basilk/package.nix b/pkgs/by-name/ba/basilk/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = pname;
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-b77vVf+WbDNzKwGaMJvgMEMCC41h5TXmg45OM9g4v+4=";
> +  };
> +
> +  cargoHash = "sha256-ZYyRUqWbwAoNaGuCXJvqWTgUm5jNpihqvPe5SsfjEq4=";
> +
> +  meta = with lib; {

```suggestion
  meta =  {
```
