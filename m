From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wike: fix gnome shell search integration
Date: Mon, 03 Feb 2025 17:52:03 +0000
Message-ID: <376292.rc1939797876@nixpkgs.nixlore.dev>
In-Reply-To: <376292.rc1939781054@nixpkgs.nixlore.dev>
References: <376292@nixpkgs.nixlore.dev> <376292.rc1939781054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376292#discussion_r1939797876
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wike/package.nix b/pkgs/by-name/wi/wike/package.nix
> @@ -61,6 +65,7 @@ python3.pkgs.buildPythonApplication rec {
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>  
>      patchShebangs --update $out/share/wike/wike-sp
> +    wrapPythonProgramsIn "$out/share/wike" "$out $pythonPath"

how could I do that?
