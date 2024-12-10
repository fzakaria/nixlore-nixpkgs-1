From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inkscape: 1.3.2 -> 1.4
Date: Tue, 10 Dec 2024 21:24:51 +0000
Message-ID: <348253.rc1878876133@nixpkgs.nixlore.dev>
In-Reply-To: <348253.rc1878442152@nixpkgs.nixlore.dev>
References: <348253@nixpkgs.nixlore.dev> <348253.rc1878442152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348253#discussion_r1878876133
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -48,32 +46,36 @@
>  let
>    python3Env = python3.withPackages
>      (ps: with ps; [
> +      # tomlq --slurp 'map(.tool.poetry.dependencies | to_entries | map(.key)) | flatten | map(ascii_downcase) | unique' $(fd pyproject.toml ~/Dokumente/repos/inkscape-extensions)

Awesome idea, thank you!
