From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typeinc: init at 1.0.1
Date: Fri, 27 Jun 2025 11:52:03 +0000
Message-ID: <418369.rc2171783439@nixpkgs.nixlore.dev>
In-Reply-To: <418369.patch.1e52bfac959e@nixpkgs.nixlore.dev>
References: <418369@nixpkgs.nixlore.dev> <418369.patch.1e52bfac959e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418369#discussion_r2171783439
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typeinc/package.nix b/pkgs/by-name/ty/typeinc/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "AnirudhG07";
> +    repo = "Typeinc";
> +    tag = "v${version}";
> +    hash = "sha256-WxNI/2FNVYmeZC7YsaythYPjto+3bSCFOhP+OJ1tZw8=";
> +  };
> +
> +  pyproject = true;

```suggestion
  pyproject = true;
  
  nativeBuildInputs = [ installShellFiles ];
  
```
