From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.flask-sock: init at 0.7.0
Date: Sun, 19 Nov 2023 10:52:03 +0000
Message-ID: <268194.rc1398376431@nixpkgs.nixlore.dev>
In-Reply-To: <268194.patch.bb3d86a20ced@nixpkgs.nixlore.dev>
References: <268194@nixpkgs.nixlore.dev> <268194.patch.bb3d86a20ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268194#discussion_r1398376431
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-sock/default.nix b/pkgs/development/python-modules/flask-sock/default.nix
> @@ -0,0 +1,53 @@
> +{ lib
> +, buildPythonPackage
> +, pytestCheckHook
> +, python-socketio
> +, pythonOlder
> +, coverage

```suggestion
, pythonOlder
```
These are unused
