From: "ghthor" <ghthor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tabby: init at 0.7.0 take 2
Date: Sat, 02 Mar 2024 21:00:19 +0000
Message-ID: <291744.rc1510075469@nixpkgs.nixlore.dev>
In-Reply-To: <291744.rc1508254816@nixpkgs.nixlore.dev>
References: <291744@nixpkgs.nixlore.dev> <291744.rc1508254816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291744#discussion_r1510075469
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ;
> +
> +  postInstall = ''
> +    ${if nvidia then ''
> +    addOpenGLRunpath "$out/bin/tabby"
> +    '' else ''
> +    ''}
> +  '';

1. @de11n See #292873
