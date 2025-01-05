From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-aggregator: 2.1.0 -> 4.0.2
Date: Sun, 05 Jan 2025 17:31:59 +0000
Message-ID: <371198.rc1903311514@nixpkgs.nixlore.dev>
In-Reply-To: <371198.patch.08e3fd17ac87@nixpkgs.nixlore.dev>
References: <371198@nixpkgs.nixlore.dev> <371198.patch.08e3fd17ac87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371198#discussion_r1903311514
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-aggregator/package.nix b/pkgs/by-name/gi/git-aggregator/package.nix
> @@ -1,17 +1,19 @@
> [...]
>    pname = "git-aggregator";
> -  version = "2.1.0";
> +  version = "4.0.2";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-79xNPzYP1j71sU5wZM5e2xTqQExqQEdxXPxbk4T/Scw=";
> +  src = fetchFromGitHub {

fetchPypi fails for the new version due to #369009
