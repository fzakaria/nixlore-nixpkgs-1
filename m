From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stown: new package contribution
Date: Sat, 22 Mar 2025 10:50:46 +0000
Message-ID: <389975.rc2008746005@nixpkgs.nixlore.dev>
In-Reply-To: <389975.rc2008740896@nixpkgs.nixlore.dev>
References: <389975@nixpkgs.nixlore.dev> <389975.rc2008740896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389975#discussion_r2008746005
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stown/package.nix b/pkgs/by-name/st/stown/package.nix
> @@ -0,0 +1,46 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  python3Packages,

Hello @GaetanLepage . Does this mean you object to alphabetic ordering, or am I missing something? It should not have any semantic effect, or does it?
