From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castero: init at 0.9.5
Date: Sat, 13 Apr 2024 06:19:15 +0000
Message-ID: <303771.rc1563749868@nixpkgs.nixlore.dev>
In-Reply-To: <303771.patch.87ef9f4b1598@nixpkgs.nixlore.dev>
References: <303771@nixpkgs.nixlore.dev> <303771.patch.87ef9f4b1598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303771#discussion_r1563749868
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/castero/package.nix b/pkgs/by-name/ca/castero/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "castero";
> +  version = "0.9.5";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "xgi";
> +    repo = pname;

usage of pname is considered anti-pattern

https://github.com/NixOS/nixpkgs/issues/277994
