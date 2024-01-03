From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira-math: init at 0.3.4
Date: Wed, 03 Jan 2024 18:33:32 +0000
Message-ID: <278225.rc1440787233@nixpkgs.nixlore.dev>
In-Reply-To: <278225.r1802868906@nixpkgs.nixlore.dev>
References: <278225@nixpkgs.nixlore.dev> <278225.r1802868906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278225#discussion_r1440787233
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fira-math/next.nix b/pkgs/data/fonts/fira-math/next.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "firamath";
> +    rev = "4bd85bc943eb6a194cfc090f7e194aa27d8f8419";
> +    hash = "sha256-1skakzdvzf7nX2un7b9aCSj1pzBAQuueZEU7B1nARa4=";
> +  };
> +
> +  dontUnpack = false;
> +
> +  buildInputs = [

```suggestion
  nativeBuildInputs = [
```
