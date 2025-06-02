From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fittrackee: 0.9.10 -> 0.10.2
Date: Mon, 02 Jun 2025 18:33:42 +0000
Message-ID: <413109.rc2121891721@nixpkgs.nixlore.dev>
In-Reply-To: <413109.patch.88360220fbf8@nixpkgs.nixlore.dev>
References: <413109@nixpkgs.nixlore.dev> <413109.patch.88360220fbf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413109#discussion_r2121891721
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dramatiq-abort/default.nix b/pkgs/development/python-modules/dramatiq-abort/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  nativeCheckInputs = [
> +    redis
> +    tox
> +  ];
> +
> +  pythonImportsCheck = [ "dramatiq_abort" ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
https://github.com/NixOS/nixpkgs/issues/208242
