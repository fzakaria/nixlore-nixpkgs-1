From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trueseeing: fix build
Date: Wed, 17 Jan 2024 16:36:12 +0000
Message-ID: <281455.rc1456027967@nixpkgs.nixlore.dev>
In-Reply-To: <281455.rc1455500497@nixpkgs.nixlore.dev>
References: <281455@nixpkgs.nixlore.dev> <281455.rc1455500497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281455#discussion_r1456027967
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/trueseeing/default.nix b/pkgs/tools/security/trueseeing/default.nix
> @@ -15,22 +15,20 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>    propagatedBuildInputs = with python3.pkgs; [
>      attrs
> -    ipython
>      jinja2
>      lxml
>      pypubsub
>      pyyaml
> +    termcolor

We should probably open an issue upstream to let them know that they should bump the termcolor dependency, could you take care of it ?
