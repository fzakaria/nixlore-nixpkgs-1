From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rill: init at 0.46.6
Date: Mon, 14 Oct 2024 08:06:06 +0000
Message-ID: <323429.rc1798949820@nixpkgs.nixlore.dev>
In-Reply-To: <323429.patch.ba660589411f@nixpkgs.nixlore.dev>
References: <323429@nixpkgs.nixlore.dev> <323429.patch.ba660589411f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323429#discussion_r1798949820
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://www.rilldata.com";
> +    description = "Effortlessly transforming data sets into powerful, opinionated dashboards using SQL";
> +    maintainers = with lib.maintainers; [ ByteSudoer ];
> +    platforms = [ "x86_64-linux" ];
> +    license = with lib.licenses;[ apsl20 ];

```suggestion
    license = with lib.licenses;[ asl20 ];
```
