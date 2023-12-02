From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdrop: init at 0.2.4
Date: Sat, 02 Dec 2023 13:02:17 +0000
Message-ID: <271613.rc1412796952@nixpkgs.nixlore.dev>
In-Reply-To: <271613.patch.fb95efda8e00@nixpkgs.nixlore.dev>
References: <271613@nixpkgs.nixlore.dev> <271613.patch.fb95efda8e00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271613#discussion_r1412796952
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdrop/package.nix b/pkgs/by-name/hd/hdrop/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    scdoc
> +  ];
> +
> +  makeFlags = ["PREFIX=$(out)"];

```suggestion
  makeFlags = [ "PREFIX=$(out)" ];
```
