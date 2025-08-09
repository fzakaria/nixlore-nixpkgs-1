From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cibuildwheel: init at 4.2.0
Date: Sat, 09 Aug 2025 19:11:33 +0000
Message-ID: <423815.rc2264932323@nixpkgs.nixlore.dev>
In-Reply-To: <423815.rc2263810075@nixpkgs.nixlore.dev>
References: <423815@nixpkgs.nixlore.dev> <423815.rc2263810075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423815#discussion_r2264932323
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dependency-groups/default.nix b/pkgs/development/python-modules/dependency-groups/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "dependency-groups";
> +  version = "1.3.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "pypa";
> +    repo = pname;
> +    rev = version;

TIL, thanks!
