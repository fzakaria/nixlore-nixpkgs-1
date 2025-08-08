From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-user-stars: init at 0-unstable-2021-11-15
Date: Fri, 08 Aug 2025 05:36:51 +0000
Message-ID: <413191.rc2261977850@nixpkgs.nixlore.dev>
In-Reply-To: <413191.patch.edfda0ade02f@nixpkgs.nixlore.dev>
References: <413191@nixpkgs.nixlore.dev> <413191.patch.edfda0ade02f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413191#discussion_r2261977850
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-user-stars/package.nix b/pkgs/by-name/gh/gh-user-stars/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  propagatedBuildInput = with pkgs; [
> +    fzf
> +    gh
> +    jq
> +  ];
> +
> +  installPhase = ''

```suggestion
  installPhase = ''
  runHook preInstall
  
```
