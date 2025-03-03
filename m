From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.aiosseclient: init at 0.1.3
Date: Mon, 03 Mar 2025 16:59:09 +0000
Message-ID: <386076.rc1977863916@nixpkgs.nixlore.dev>
In-Reply-To: <386076.patch.cda51909e082@nixpkgs.nixlore.dev>
References: <386076@nixpkgs.nixlore.dev> <386076.patch.cda51909e082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386076#discussion_r1977863916
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosseclient/default.nix b/pkgs/development/python-modules/aiosseclient/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "aiosseclient";
> +  version = "0.1.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ebraminio";
> +    repo = "aiosseclient";
> +    rev = version;

```suggestion
    tag = version;
