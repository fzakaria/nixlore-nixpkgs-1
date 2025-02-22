From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.whisper: cleanup
Date: Sat, 22 Feb 2025 13:50:38 +0000
Message-ID: <382964.rc1966519215@nixpkgs.nixlore.dev>
In-Reply-To: <382964.patch.a7ec7d1126dc@nixpkgs.nixlore.dev>
References: <382964@nixpkgs.nixlore.dev> <382964.patch.a7ec7d1126dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382964#discussion_r1966519215
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whisper/default.nix b/pkgs/development/python-modules/whisper/default.nix
> @@ -33,13 +36,16 @@ buildPythonPackage rec {
> [...]
>    pythonImportsCheck = [ "whisper" ];
>  
> -  meta = with lib; {
> +  meta = {
>      homepage = "https://github.com/graphite-project/whisper";
>      description = "Fixed size round-robin style database";
> -    maintainers = with maintainers; [
> +    changelog = "https://graphite.readthedocs.io/en/latest/releases/${

https://graphite.readthedocs.io/
-> points to the documentation of graphite?
Maybe I'm missing something.
