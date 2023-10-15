From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] comictagger: init at 1.5.5
Date: Sun, 15 Oct 2023 20:15:48 +0000
Message-ID: <261218.rc1359943346@nixpkgs.nixlore.dev>
In-Reply-To: <261218.patch.aebb76f99c1f@nixpkgs.nixlore.dev>
References: <261218@nixpkgs.nixlore.dev> <261218.patch.aebb76f99c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261218#discussion_r1359943346
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comictagger/package.nix b/pkgs/by-name/co/comictagger/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "comictagger";
> +  version = "1.5.5";
> +  format = "pyproject";
> +
> +  src = fetchgit {

can you use `fetchFromGitHub` ?
