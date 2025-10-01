From: "ForgottenBeast" <ForgottenBeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onionbalance: init at 0.2.4
Date: Wed, 01 Oct 2025 07:19:35 +0000
Message-ID: <418363.rc2393675098@nixpkgs.nixlore.dev>
In-Reply-To: <418363.rc2392485187@nixpkgs.nixlore.dev>
References: <418363@nixpkgs.nixlore.dev> <418363.rc2392485187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418363#discussion_r2393675098
X-GitHub-Login: ForgottenBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onionbalance/package.nix b/pkgs/by-name/on/onionbalance/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +python313Packages.buildPythonPackage rec {
> +  pname = "onionbalance";
> +  version = "0.2.4";
> +  src = fetchFromGitLab {
> +    domain = "gitlab.torproject.org";
> +    owner = "tpo";
> +    repo = "onion-services/onionbalance";
> +    rev = "36938bf60cc71745fc9ac7b44a79ec9c06ac620e";

because I didn't know any better actually!
fixed btw
