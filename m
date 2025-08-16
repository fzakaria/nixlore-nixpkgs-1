From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-toolbox: init at 1.8.0
Date: Sat, 16 Aug 2025 17:14:29 +0000
Message-ID: <417565.rc2280512411@nixpkgs.nixlore.dev>
In-Reply-To: <417565@nixpkgs.nixlore.dev>
References: <417565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417565#discussion_r2280512411
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/genai-toolbox/package.nix b/pkgs/by-name/ge/genai-toolbox/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Open-source MCP server for databases";
> +    homepage = "https://github.com/googleapis/genai-toolbox";
> +    changelog = "https://github.com/googleapis/genai-toolbox/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.linux;

I test it on darwin, it seems to be working fine

```suggestion
```
