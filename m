From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markitdown: unstable-2024-12-18 -> 0.1.1
Date: Thu, 24 Apr 2025 23:41:39 +0000
Message-ID: <401090.rc2059377996@nixpkgs.nixlore.dev>
In-Reply-To: <401090.patch.73873af859eb@nixpkgs.nixlore.dev>
References: <401090@nixpkgs.nixlore.dev> <401090.patch.73873af859eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401090#discussion_r2059377996
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markitdown/default.nix b/pkgs/development/python-modules/markitdown/default.nix
> @@ -63,6 +74,9 @@ buildPythonPackage {
>    disabledTests = [
>      # Require network access
>      "test_markitdown_remote"
> +    "test_module_vectors"

Also requiring network access or do you need to document another cause?
