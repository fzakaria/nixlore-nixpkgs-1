From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.flask-simpleldap: init at 2.0.0
Date: Mon, 24 Jun 2024 20:17:20 +0000
Message-ID: <293002.rc1651564810@nixpkgs.nixlore.dev>
In-Reply-To: <293002.rc1651500304@nixpkgs.nixlore.dev>
References: <293002@nixpkgs.nixlore.dev> <293002.rc1651500304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293002#discussion_r1651564810
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-simpleldap/default.nix b/pkgs/development/python-modules/flask-simpleldap/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, flask
> +, python-ldap
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "flask-simpleldap";
> +  version = "1.4.0";
> +  format = "setuptools";

v2 came out after I created the PR 🙈

I've fixed the code review comments (:
