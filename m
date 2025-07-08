From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-github-copilot: init at 0.3.1
Date: Tue, 08 Jul 2025 01:02:22 +0000
Message-ID: <423311.rc2191269240@nixpkgs.nixlore.dev>
In-Reply-To: <423311.patch.9522316d4f3d@nixpkgs.nixlore.dev>
References: <423311@nixpkgs.nixlore.dev> <423311.patch.9522316d4f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423311#discussion_r2191269240
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-github-copilot/default.nix b/pkgs/development/python-modules/llm-github-copilot/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pythonImportsCheck = [ "llm_github_copilot" ];
> +
> +  passthru.tests = llm.mkPluginTest llm-github-copilot;
> +
> +  meta = {
> +    description = "LLM plugin providing access to GitHub Copilot";
> +    homepage = "https://github.com/jmdaly/llm-github-copilot";
> +    license = "unknown";

> [pyproject.toml](https://github.com/jmdaly/llm-github-copilot/blob/4b09ecc63b901f349a75c48f0c110ee0fa2de65f/pyproject.toml#L7)
> license = { text = "Apache-2.0" }

```suggestion
    license = lib.licenses.asl20;
```
