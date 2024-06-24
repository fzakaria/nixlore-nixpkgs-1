From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.flask-simpleldap: init at 2.0.0
Date: Mon, 24 Jun 2024 19:01:28 +0000
Message-ID: <293002.rc1651493087@nixpkgs.nixlore.dev>
In-Reply-To: <293002.patch.34d4a3a83efa@nixpkgs.nixlore.dev>
References: <293002@nixpkgs.nixlore.dev> <293002.patch.34d4a3a83efa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293002#discussion_r1651493087
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-simpleldap/default.nix b/pkgs/development/python-modules/flask-simpleldap/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  propagatedBuildInputs = [
> +    flask
> +    python-ldap
> +  ];
> +
> +  pythonImportsCheck = [
> +    "flask_simpleldap"
> +  ];

```suggestion
  pythonImportsCheck = [ "flask_simpleldap" ];
```
