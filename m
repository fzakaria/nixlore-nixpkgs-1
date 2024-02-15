From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gerbolyze: init at v3.1.7, gerbonara: init at v1.2.0
Date: Thu, 15 Feb 2024 00:21:03 +0000
Message-ID: <286368.rc1490221005@nixpkgs.nixlore.dev>
In-Reply-To: <286368.patch.f0962ef6a559@nixpkgs.nixlore.dev>
References: <286368@nixpkgs.nixlore.dev> <286368.patch.f0962ef6a559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286368#discussion_r1490221005
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gerbonara/default.nix b/pkgs/development/python-modules/gerbonara/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  pythonImportsCheck = [ "gerbonara" ];
> +
> +  # Test environment is exceptionally tricky to get set up, so skip for now.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Pythonic library for reading/modifying/writing Gerber/Excellon/IPC-356 files.";

```suggestion
    description = "Pythonic library for reading/modifying/writing Gerber/Excellon/IPC-356 files";
```
