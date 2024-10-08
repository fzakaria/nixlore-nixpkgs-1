From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.flask-simpleldap: init at 2.0.0
Date: Tue, 08 Oct 2024 22:53:25 +0000
Message-ID: <293002.rc1792594574@nixpkgs.nixlore.dev>
In-Reply-To: <293002.rc1690636375@nixpkgs.nixlore.dev>
References: <293002@nixpkgs.nixlore.dev> <293002.rc1690636375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293002#discussion_r1792594574
X-GitHub-Login: kip93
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

Checking for outdated packages for the 24.11 release cycle I noticed I never changed this, sorry! It's fixed now.
