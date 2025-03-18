From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets-unstable: 2024-12-02 -> 2025-03-12
Date: Tue, 18 Mar 2025 17:39:02 +0000
Message-ID: <390984.rc2001614002@nixpkgs.nixlore.dev>
In-Reply-To: <390984.patch.ee1e417d8846@nixpkgs.nixlore.dev>
References: <390984@nixpkgs.nixlore.dev> <390984.patch.ee1e417d8846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390984#discussion_r2001614002
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lap/default.nix b/pkgs/development/python-modules/lap/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "lap";
> +  version = "0.5.12";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    pname = "lap";

Why not `inherit pname`? Like all most `fetchPypi` calls..
