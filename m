From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 08 Jul 2024 14:37:29 +0000
Message-ID: <325541.rc1668769976@nixpkgs.nixlore.dev>
In-Reply-To: <325541.patch.a41a5502744d@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.patch.a41a5502744d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1668769976
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aeidon/default.nix b/pkgs/development/python-modules/aeidon/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [ "aeidon" ];
> +
> +  meta = with lib; {
> +    description = "Reading, writing and manipulationg text-based subtitle files";
> +    homepage = "https://github.com/otsaloma/gaupol";
> +    license = licenses.gpl3;

`licenses.gpl3` is deprecated in favour of `licenses.gpl3Plus` and `licenses.gpl3Only`.
