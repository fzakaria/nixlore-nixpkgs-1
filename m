From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-ollama: init at 0.8.1
Date: Wed, 08 Jan 2025 12:53:46 +0000
Message-ID: <344746.rc1907139689@nixpkgs.nixlore.dev>
In-Reply-To: <344746.patch.a739cd98f964@nixpkgs.nixlore.dev>
References: <344746@nixpkgs.nixlore.dev> <344746.patch.a739cd98f964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344746#discussion_r1907139689
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llm-ollama/package.nix b/pkgs/by-name/ll/llm-ollama/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    owner = "taketwo";
> +    repo = "llm-ollama";
> +    tag = version;
> +    hash = "sha256-9AgHX2FJRXSKZOLt7JR/9Fg4i2HGNQY2vSsJa4+2BGQ=";
> +  };
> +
> +  disabled = python3Packages.pythonOlder "3.8";
> +

```suggestion
```
Up to you, but according to me, this serves no purpose and can be removed.
