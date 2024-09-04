From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] instant-scala: init at 0.1.0
Date: Wed, 04 Sep 2024 12:32:57 +0000
Message-ID: <337451.rc1743698635@nixpkgs.nixlore.dev>
In-Reply-To: <337451.r2280025837@nixpkgs.nixlore.dev>
References: <337451@nixpkgs.nixlore.dev> <337451.r2280025837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337451#discussion_r1743698635
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/instant-scala/default.nix b/pkgs/development/tools/misc/instant-scala/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "jqSvKTL8NzqjwqDj/+55YWecx2bnzuArP8RdfH5q/1U=";
> +  };
> +  
> +  propagateBuildInputs = [
> +    pkgs.bash
> +    pkgs.scala-cli
> +  ];

```suggestion
  propagateBuildInputs = with pkgs;[
    scala-cli
  ];
```
