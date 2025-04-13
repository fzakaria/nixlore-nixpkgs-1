From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: rev -> tag
Date: Sun, 13 Apr 2025 10:09:26 +0000
Message-ID: <397676.rc2041091175@nixpkgs.nixlore.dev>
In-Reply-To: <397676.rc2041089392@nixpkgs.nixlore.dev>
References: <397676@nixpkgs.nixlore.dev> <397676.rc2041089392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397676#discussion_r2041091175
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/j/j/package.nix b/pkgs/by-name/j/j/package.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "jsoftware";
>      repo = "jsource";
> -    rev = "${version}";
> +    tag = "${version}";

Nice, I missed that one.
