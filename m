From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haikuporter: init at 1.3.0
Date: Sat, 09 Aug 2025 09:41:21 +0000
Message-ID: <394872.rc2264634572@nixpkgs.nixlore.dev>
In-Reply-To: <394872.patch.bc1534ea8aec@nixpkgs.nixlore.dev>
References: <394872@nixpkgs.nixlore.dev> <394872.patch.bc1534ea8aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394872#discussion_r2264634572
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haikuporter/package.nix b/pkgs/by-name/ha/haikuporter/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  nativeBuildInputs = [ python3.pkgs.pythonRelaxDepsHook ];
> +
> +  pythonImportsCheck = [
> +    "HaikuPorter"
> +  ];
> +
> +  meta = {
> +    description = "The tool that builds HaikuPorts recipes";

```suggestion
    description = "Tool that builds HaikuPorts recipes";
```
Not start with the definite or an indefinite article.
