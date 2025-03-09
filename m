From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pglive: init at 0.8.2
Date: Sun, 09 Mar 2025 20:03:06 +0000
Message-ID: <383022.rc1986408633@nixpkgs.nixlore.dev>
In-Reply-To: <383022.patch.d07b582d44b7@nixpkgs.nixlore.dev>
References: <383022@nixpkgs.nixlore.dev> <383022.patch.d07b582d44b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383022#discussion_r1986408633
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pglive/default.nix b/pkgs/development/python-modules/pglive/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pname = "pglive";
> +  version = "0.8.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "domarm-comat";
> +    repo = "pglive";
> +    tag = "v${version}";

upstream made a typo in tag 

```
v.0.8.2
```
