From: "dsalwasser" <dsalwasser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaminpar: init at 3.5.1
Date: Mon, 26 May 2025 16:18:06 +0000
Message-ID: <394871.rc2107621651@nixpkgs.nixlore.dev>
In-Reply-To: <394871.rc2107331079@nixpkgs.nixlore.dev>
References: <394871@nixpkgs.nixlore.dev> <394871.rc2107331079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394871#discussion_r2107621651
X-GitHub-Login: dsalwasser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaminpar/package.nix b/pkgs/by-name/ka/kaminpar/package.nix
> @@ -0,0 +1,87 @@
> +{
> +  cmake,
> +  fetchFromGitHub,
> +  lib,

Oh, I was initially confused about which order the input arguments should follow. I assumed it was meant to be alphabetical. I've updated the order now to match the recommended structure. Thanks for the clarification!
