From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mkdocs-include-markdown-plugin: init at 6.0.4
Date: Fri, 29 Dec 2023 14:07:27 +0000
Message-ID: <277351.rc1438269855@nixpkgs.nixlore.dev>
In-Reply-To: <277351.r1799015054@nixpkgs.nixlore.dev>
References: <277351@nixpkgs.nixlore.dev> <277351.r1799015054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277351#discussion_r1438269855
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-include-markdown-plugin/default.nix b/pkgs/development/python-modules/mkdocs-include-markdown-plugin/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pyproject = true;
> +  doCheck = false;
> +
> +  nativeBuildInputs = [ hatchling mkdocs ];
> +  propagatedBuildInputs = [ wcmatch ];
> +
> +  meta = with lib; {
> +    description = "Mkdocs Markdown includer plugin.";

```suggestion
    description = "Mkdocs Markdown includer plugin";
```
