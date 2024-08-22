From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pylance: 0.15.0 -> 0.16.1, python312Packages:lancedb: 0.11.0 -> 0.12.0
Date: Thu, 22 Aug 2024 13:59:22 +0000
Message-ID: <334408.rc1727118183@nixpkgs.nixlore.dev>
In-Reply-To: <334408.rc1717013334@nixpkgs.nixlore.dev>
References: <334408@nixpkgs.nixlore.dev> <334408.rc1717013334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334408#discussion_r1727118183
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
> @@ -63,6 +64,7 @@ buildPythonPackage rec {
>    dependencies = [
>      numpy
>      pyarrow
> +    torch

Done. And hopefully done correctly.
