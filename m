From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] termineter: init at 1.0.4
Date: Wed, 27 Dec 2023 17:45:59 +0000
Message-ID: <277125.rc1437176251@nixpkgs.nixlore.dev>
In-Reply-To: <277125.patch.51b08120a27a@nixpkgs.nixlore.dev>
References: <277125@nixpkgs.nixlore.dev> <277125.patch.51b08120a27a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277125#discussion_r1437176251
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termineter/package.nix b/pkgs/by-name/te/termineter/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +, python3
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "termineter";
> +  version = "1.0.4";
> +
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
#254136
