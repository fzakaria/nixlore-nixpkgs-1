From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] age-plugin-xwing: init at 0.2.0
Date: Sat, 09 Aug 2025 21:36:42 +0000
Message-ID: <380587.rc2264986352@nixpkgs.nixlore.dev>
In-Reply-To: <380587@nixpkgs.nixlore.dev>
References: <380587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380587#discussion_r2264986352
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-xwing/package.nix b/pkgs/by-name/ag/age-plugin-xwing/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Rixxc";
> +    repo = "age-plugin-xwing";
> +    tag = "v${version}";
> +    hash = "sha256-jjIArFXbFjhemBDbJdphhWfqID/UGmOxBUeKTIT+2jU=";
> +  };
> +
> +  useFetchCargoVendor = true;

```suggestion
```
no need
