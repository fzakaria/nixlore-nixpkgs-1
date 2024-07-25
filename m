From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.flask-simpleldap: init at 2.0.0
Date: Thu, 25 Jul 2024 01:00:06 +0000
Message-ID: <293002.rc1690636375@nixpkgs.nixlore.dev>
In-Reply-To: <293002.patch.34d4a3a83efa@nixpkgs.nixlore.dev>
References: <293002@nixpkgs.nixlore.dev> <293002.patch.34d4a3a83efa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293002#discussion_r1690636375
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-simpleldap/default.nix b/pkgs/development/python-modules/flask-simpleldap/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "2.0.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "alexferl";
> +    repo = pname;

```suggestion
    repo = "flask-simpleldap";
```

We consider this an anti-pattern, since pname is overridable
