From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RABBIT: init at 1.0.0
Date: Sun, 31 Mar 2024 10:55:39 +0000
Message-ID: <300209.rc1545610574@nixpkgs.nixlore.dev>
In-Reply-To: <300209.patch.68a3400aadd2@nixpkgs.nixlore.dev>
References: <300209@nixpkgs.nixlore.dev> <300209.patch.68a3400aadd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300209#discussion_r1545610574
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rabbit/package.nix b/pkgs/by-name/ra/rabbit/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    python3.pkgs.setuptools
> +    python3.pkgs.wheel
> +    python3.pkgs.pythonRelaxDepsHook
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

I am not a Python expert, but nowadays this is written as
```suggestion
  dependencies = with python3.pkgs; [
```
