From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mujoco: 2.3.7 -> 3.0.1, add Python bindings
Date: Tue, 07 Nov 2023 19:22:53 +0000
Message-ID: <266099.rc1385447994@nixpkgs.nixlore.dev>
In-Reply-To: <266099.patch.e4346914e19f@nixpkgs.nixlore.dev>
References: <266099@nixpkgs.nixlore.dev> <266099.patch.e4346914e19f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266099#discussion_r1385447994
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glfw/default.nix b/pkgs/development/python-modules/glfw/default.nix
> @@ -12,35 +7,29 @@ buildPythonPackage rec {
> [...]
> +  pythonImportsCheck = [ "glfw" ];
>  
>    meta = with lib; {
>      description = "Python bindings for GLFW";
>      homepage = "https://github.com/FlorianRhiem/pyGLFW";
> -    changelog = "https://github.com/FlorianRhiem/pyGLFW/blob/v${version}/CHANGELOG.md";
> +    changelog =
> +      "https://github.com/FlorianRhiem/pyGLFW/blob/v${version}/CHANGELOG.md";

nit: unnecessary, let's keep the git blame clean
