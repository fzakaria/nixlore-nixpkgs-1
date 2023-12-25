From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-mdeditor: init at 0.1.20
Date: Mon, 25 Dec 2023 13:38:53 +0000
Message-ID: <276162.rc1436092876@nixpkgs.nixlore.dev>
In-Reply-To: <276162.rc1436053651@nixpkgs.nixlore.dev>
References: <276162@nixpkgs.nixlore.dev> <276162.rc1436053651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276162#discussion_r1436092876
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-mdeditor/default.nix b/pkgs/development/python-modules/django-mdeditor/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, buildPythonPackage
> +, fetchFromGitHub
> +, django
> +}:
> +let
> +  version = "0.1.20";
> +in
> +buildPythonPackage {

you could, I also like it more this way, but if you do it with let in it saves 8 bytes on compilation
