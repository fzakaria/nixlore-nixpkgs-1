From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] oterm: 0.7.3 -> 0.8.3
Date: Sat, 01 Feb 2025 22:34:11 +0000
Message-ID: <378400.rc1938357858@nixpkgs.nixlore.dev>
In-Reply-To: <378400.rc1938342341@nixpkgs.nixlore.dev>
References: <378400@nixpkgs.nixlore.dev> <378400.rc1938342341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378400#discussion_r1938357858
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-settings/default.nix b/pkgs/development/python-modules/pydantic-settings/default.nix
> @@ -14,7 +14,7 @@
>  let
>    self = buildPythonPackage rec {
>      pname = "pydantic-settings";
> -    version = "2.5.2";
> +    version = "2.7.1";

Try `pythonRelaxDeps = [ "pydantic-settings" ]` instead.
Upstream also relaxed the requirement https://github.com/modelcontextprotocol/python-sdk/commit/0d48a4494fc60d350ed1b10a88edc8b06f716d65
