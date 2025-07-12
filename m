From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/by-name/{m,n}*: migrate to pyproject = true
Date: Sat, 12 Jul 2025 16:46:01 +0000
Message-ID: <423900.rc2202816395@nixpkgs.nixlore.dev>
In-Reply-To: <423900.patch.3c186416e580@nixpkgs.nixlore.dev>
References: <423900@nixpkgs.nixlore.dev> <423900.patch.3c186416e580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423900#discussion_r2202816395
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntlmrecon/package.nix b/pkgs/by-name/nt/ntlmrecon/package.nix
> @@ -16,6 +16,8 @@ python3.pkgs.buildPythonApplication rec {
>      sha256 = "0rrx49li2l9xlcax84qxjf60nbzp3fgq77c36yqmsp0pc9i89ah6";
>    };
>  
> +  build-system = with python3.pkgs; [ setuptools ];
> +
>    propagatedBuildInputs = with python3.pkgs; [

Should this be `dependencies`?
