From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markitdown: unstable-2024-12-18 -> 0.1.1
Date: Fri, 25 Apr 2025 08:01:57 +0000
Message-ID: <401090.rc2059757895@nixpkgs.nixlore.dev>
In-Reply-To: <401090.rc2059377996@nixpkgs.nixlore.dev>
References: <401090@nixpkgs.nixlore.dev> <401090.rc2059377996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401090#discussion_r2059757895
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markitdown/default.nix b/pkgs/development/python-modules/markitdown/default.nix
> @@ -63,6 +74,9 @@ buildPythonPackage {
>    disabledTests = [
>      # Require network access
>      "test_markitdown_remote"
> +    "test_module_vectors"

all seem to require network access
