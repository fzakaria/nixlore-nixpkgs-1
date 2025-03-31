From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haikuporter: init at 1.3.0
Date: Mon, 31 Mar 2025 22:21:42 +0000
Message-ID: <394872.rc2021851996@nixpkgs.nixlore.dev>
In-Reply-To: <394872.patch.bc1534ea8aec@nixpkgs.nixlore.dev>
References: <394872@nixpkgs.nixlore.dev> <394872.patch.bc1534ea8aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394872#discussion_r2021851996
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haikuporter/package.nix b/pkgs/by-name/ha/haikuporter/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "HaikuPorter"
> +  ];
> +
> +  meta = {
> +    description = "The tool that builds HaikuPorts recipes";
> +    homepage = "https://github.com/haikuports/haikuporter";

```suggestion
    homepage = "https://github.com/haikuports/haikuporter";
    changelog = "https://github.com/haikuports/haikuporter/releases/tag/${version}";
```
