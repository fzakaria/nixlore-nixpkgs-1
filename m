From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] antora-lunr-extension: init at 1.0.0-alpha.8
Date: Tue, 08 Oct 2024 10:50:04 +0000
Message-ID: <332341.rc1791648978@nixpkgs.nixlore.dev>
In-Reply-To: <332341.rc1790617540@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev> <332341.rc1790617540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341#discussion_r1791648978
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antora-ui-default/package.nix b/pkgs/by-name/an/antora-ui-default/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +}:
> +let
> +  srcFetchFromGitLab = {
> +    hash = "sha256-q2FwkwzjanxTIxjMpCyMpzPt782uYZiWVdZ7Eev79oM=";
> +    owner = "trueNAHO";
> +    repo = "antora-ui-default";
> +    rev = "83bf9bf5f22a6dee397f8b089eb0315c14a278b5";
> +  };

According to https://github.com/NixOS/nixpkgs/pull/332341#discussion_r1790617183, I will inline the `pname` value. However, the `srcFetchFromGitLab` values are also used to generate the following documentation URL: 

https://github.com/NixOS/nixpkgs/blob/b63ef6df743c3164c259524875c896273d0008d5/pkgs/by-name/an/antora-ui-default/package.nix#L34

Should I inline all `srcFetchFromGitLab` instances or only `pname`?
