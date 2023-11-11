From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix flask-mongoengine & flask-admin
Date: Sat, 11 Nov 2023 21:55:53 +0000
Message-ID: <266741.rc1390291239@nixpkgs.nixlore.dev>
In-Reply-To: <266741.rc1390269925@nixpkgs.nixlore.dev>
References: <266741@nixpkgs.nixlore.dev> <266741.rc1390269925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266741#discussion_r1390291239
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-mongoengine/default.nix b/pkgs/development/python-modules/flask-mongoengine/default.nix
> @@ -15,18 +15,20 @@
>  
>  buildPythonPackage rec {
>    pname = "flask-mongoengine";
> -  version = "1.0.0";
> +  version = "unstable-2023-11-10";

Turns out setuptools-scm is not very happy with ${version}. "1.0.0" works.
