From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.llama-cpp-python: enable for Darwin
Date: Sat, 18 Jan 2025 02:52:44 +0000
Message-ID: <374698.rc1920935689@nixpkgs.nixlore.dev>
In-Reply-To: <374698.patch.888795187e29@nixpkgs.nixlore.dev>
References: <374698@nixpkgs.nixlore.dev> <374698.patch.888795187e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374698#discussion_r1920935689
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
> @@ -108,12 +116,5 @@ buildPythonPackage rec {
>      changelog = "https://github.com/abetlen/llama-cpp-python/blob/v${version}/CHANGELOG.md";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ kirillrdy ];
> -    badPlatforms = [

cc @GaetanLepage
