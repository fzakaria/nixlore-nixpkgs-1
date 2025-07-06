From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-lmstudio: init at 0.2.1
Date: Sun, 06 Jul 2025 21:16:14 +0000
Message-ID: <419464.rc2188616969@nixpkgs.nixlore.dev>
In-Reply-To: <419464.patch.a9a4d79c197d@nixpkgs.nixlore.dev>
References: <419464@nixpkgs.nixlore.dev> <419464.patch.a9a4d79c197d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419464#discussion_r2188616969
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-lmstudio/default.nix b/pkgs/development/python-modules/llm-lmstudio/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  };
> +
> +  pythonImportsCheck = [
> +    "llm_lmstudio"
> +  ];
> +
> +  meta = {
> +    description = "A plugin to use Local models via LM Studio API with https://llm.datasette.io";

Description should avoid starting with an in/determinate article:

```suggestion
    description = "Plugin to use local models via LM Studio API with https://llm.datasette.io";
```
