From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yafc-ce: init at 2.0.1
Date: Mon, 19 Aug 2024 16:30:34 +0000
Message-ID: <335230.rc1722060941@nixpkgs.nixlore.dev>
In-Reply-To: <335230.patch.e3e9e9dcd08a@nixpkgs.nixlore.dev>
References: <335230@nixpkgs.nixlore.dev> <335230.patch.e3e9e9dcd08a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335230#discussion_r1722060941
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yafc-ce/package.nix b/pkgs/by-name/ya/yafc-ce/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +buildDotnetModule rec {
> +  pname = "yafc-ce";
> +  version = "0.8.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "shpaass";
> +    repo = pname;

```suggestion
    repo = "yafc-ce";
```
https://github.com/nix-community/nixpkgs-lint/issues/21
