From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-ollama: init at 0.8.1
Date: Wed, 08 Jan 2025 11:34:05 +0000
Message-ID: <344746.rc1907044745@nixpkgs.nixlore.dev>
In-Reply-To: <344746.patch.a739cd98f964@nixpkgs.nixlore.dev>
References: <344746@nixpkgs.nixlore.dev> <344746.patch.a739cd98f964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344746#discussion_r1907044745
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llm-ollama/package.nix b/pkgs/by-name/ll/llm-ollama/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pname = "llm-ollama";
> +  version = "0.8.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "taketwo";
> +    repo = "llm-ollama";
> +    rev = "refs/tags/${version}";

```suggestion
    tag = version;
```
