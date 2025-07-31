From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-toolbox: init at 1.8.0
Date: Thu, 31 Jul 2025 05:37:56 +0000
Message-ID: <417565.rc2244396253@nixpkgs.nixlore.dev>
In-Reply-To: <417565@nixpkgs.nixlore.dev>
References: <417565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417565#discussion_r2244396253
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/genai-toolbox/package.nix b/pkgs/by-name/ge/genai-toolbox/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  versionCheckHook,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "genai-toolbox";
> +  version = "0.7.0";

Could you update to version [0.10.0](https://github.com/googleapis/genai-toolbox/releases/tag/v0.10.0)?

```suggestion
  version = "0.10.0";
```
