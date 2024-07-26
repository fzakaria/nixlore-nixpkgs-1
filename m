From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolong: init at 1.4.0
Date: Fri, 26 Jul 2024 08:14:30 +0000
Message-ID: <327803.rc1692682933@nixpkgs.nixlore.dev>
In-Reply-To: <327803.r2201209175@nixpkgs.nixlore.dev>
References: <327803@nixpkgs.nixlore.dev> <327803.r2201209175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327803#discussion_r1692682933
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/toolong/default.nix b/pkgs/development/python-modules/toolong/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    package = toolong;
> +    command = "${lib.getExe toolong} --version";
> +  };
> +
> +  meta = with lib; {
> +    description = "Terminal application to view, tail, merge, and search log files (plus JSONL)";
> +    license = licenses.mit;
> +    homepage = "www.textualize.io";

```suggestion
    homepage = "https://www.textualize.io";
```
