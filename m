From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetty: 12.0.8 -> 12.0.9, jetty_11: remove
Date: Wed, 29 May 2024 09:38:22 +0000
Message-ID: <315562.rc1618568829@nixpkgs.nixlore.dev>
In-Reply-To: <315562.patch.f8229cecb29a@nixpkgs.nixlore.dev>
References: <315562@nixpkgs.nixlore.dev> <315562.patch.f8229cecb29a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315562#discussion_r1618568829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25800,9 +25800,8 @@ with pkgs;
>  
>    jboss_mysql_jdbc = callPackage ../servers/http/jboss/jdbc/mysql { };
>  
> +  jetty_12 = callPackage ../servers/http/jetty { };
>    jetty = jetty_12;

```suggestion
  jetty = callPackage ../servers/http/jetty { };
```
