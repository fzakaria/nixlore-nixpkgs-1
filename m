From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.whisper: cleanup
Date: Sat, 22 Feb 2025 13:55:54 +0000
Message-ID: <382964.rc1966519935@nixpkgs.nixlore.dev>
In-Reply-To: <382964.rc1966519215@nixpkgs.nixlore.dev>
References: <382964@nixpkgs.nixlore.dev> <382964.rc1966519215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382964#discussion_r1966519935
X-GitHub-Login: mweinelt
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

> Whisper is a file-based time-series database format for Graphite. 

This is an enitrely unrelated whisper to openai-whisper.
