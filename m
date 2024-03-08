From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c2patool: init at 0.8.2
Date: Fri, 08 Mar 2024 14:53:20 +0000
Message-ID: <292020.rc1517820816@nixpkgs.nixlore.dev>
In-Reply-To: <292020@nixpkgs.nixlore.dev>
References: <292020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292020#discussion_r1517820816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/c2patool/default.nix b/pkgs/tools/misc/c2patool/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    homepage = "https://github.com/contentauth/c2patool";
> +    license = with licenses; [
> +      asl20
> +      /*
> +      or
> +      */
> +      mit
> +    ];

```suggestion
    license = with licenses; [ asl20 /* or */ mit ];
```
