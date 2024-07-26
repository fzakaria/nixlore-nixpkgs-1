From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolong: init at 1.4.0
Date: Fri, 26 Jul 2024 11:23:57 +0000
Message-ID: <327803.rc1692924862@nixpkgs.nixlore.dev>
In-Reply-To: <327803.patch.f5371064183a@nixpkgs.nixlore.dev>
References: <327803@nixpkgs.nixlore.dev> <327803.patch.f5371064183a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327803#discussion_r1692924862
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toolong/package.nix b/pkgs/by-name/to/toolong/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    package = toolong;
> +    command = "${lib.getExe toolong} --version";
> +  };
> +
> +  meta = with lib; {
> +    description = "Terminal application to view, tail, merge, and search log files (plus JSONL)";
> +    license = licenses.mit;
> +    homepage = "https://www.textualize.io";

```suggestion
    homepage = "https://github.com/textualize/toolong";
```
https://github.com/Textualize/toolong/blob/5aa22ee878026f46d4d265905c4e1df4d37842ae/pyproject.toml#L9

This one would be more suitable as an actual `toolong` homepage.
