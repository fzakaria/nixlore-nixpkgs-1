From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Thu, 08 May 2025 03:55:05 +0000
Message-ID: <405028.rc2078839605@nixpkgs.nixlore.dev>
In-Reply-To: <405028.patch.7f1c504836fe@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.patch.7f1c504836fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r2078839605
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phidget22/default.nix b/pkgs/development/python-modules/phidget22/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "Phidget22" ];
> +
> +  meta = {
> +    homepage = "https://www.phidgets.com/docs/Language_-_Python";
> +    changelog = "https://phidgets.com/?view=changelog";
> +    description = "Phidget22 is the official Python library for working with Phidgets in Python applications. It provides lightweight bindings to the native phidget22 library.";

Ending `.` seems to conflict with this guide https://github.com/NixOS/nixpkgs/blob/0d91072511f0c5f012904211dfb75793b88523a1/pkgs/README.md?plain=1#L406C1-L413C33

I interpreted this as `Lightweight bindings to the native C library for Phidget devices`, but please feel free to rephrase if there's a more accurate description - just sharing my take.
