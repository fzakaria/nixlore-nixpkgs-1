From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlelf: init at 0.3
Date: Tue, 02 Jan 2024 07:12:58 +0000
Message-ID: <278142.rc1439198121@nixpkgs.nixlore.dev>
In-Reply-To: <278142.rc1439088374@nixpkgs.nixlore.dev>
References: <278142@nixpkgs.nixlore.dev> <278142.rc1439088374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278142#discussion_r1439198121
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sqlelf/default.nix b/pkgs/development/tools/sqlelf/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +, sh
> +
> +# tests
> +, pytestCheckHook
> +, coreutils
> +}:
> +
> +buildPythonPackage rec {

If put under the `by-name` directory, I don't think this package will come under the `python3xPackages` namespace anymore. Please confirm this @mweinelt, as I'm doubtful of this too.
