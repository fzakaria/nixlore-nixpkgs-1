From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python packages updates
Date: Sun, 31 Mar 2024 05:11:31 +0000
Message-ID: <298486.rc1545546913@nixpkgs.nixlore.dev>
In-Reply-To: <298486.patch.693d97726fa3@nixpkgs.nixlore.dev>
References: <298486@nixpkgs.nixlore.dev> <298486.patch.693d97726fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298486#discussion_r1545546913
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aifs/default.nix b/pkgs/development/python-modules/aifs/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "OpenInterpreter";
> +    repo = "aifs";
> +    rev = "912547bfa576f4f8b9f8908b15179173376d630e";
> +    hash = "sha256-ki84Ls14jcL6OrvFZmmZfQKReVg/yKqDLXXumVsLrsY=";
> +  };
> +
> +  nativeBuildInputs = [

We should use
```suggestion
  build-system = [
```
...
