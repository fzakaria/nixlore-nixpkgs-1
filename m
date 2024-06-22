From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] concord: init at 2.2.1
Date: Sat, 22 Jun 2024 11:37:03 +0000
Message-ID: <321523.rc1649666235@nixpkgs.nixlore.dev>
In-Reply-To: <321523.patch.61b9cbba76da@nixpkgs.nixlore.dev>
References: <321523@nixpkgs.nixlore.dev> <321523.patch.61b9cbba76da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321523#discussion_r1649666235
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concord/package.nix b/pkgs/by-name/co/concord/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  makeFlags = [ "PREFIX=${placeholder "out"}"];
> +
> +  buildInputs = [ curl ];
> +
> +  meta = {
> +    description = "A Discord API wrapper library made in C";

```suggestion
    description = "Discord API wrapper library made in C";
```
