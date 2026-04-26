From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wordfence-cli: init at 5.0.1
Date: Sun, 26 Apr 2026 13:46:37 +0000
Message-ID: <409458.rc3143569943@nixpkgs.nixlore.dev>
In-Reply-To: <409458.rc2121965204@nixpkgs.nixlore.dev>
References: <409458@nixpkgs.nixlore.dev> <409458.rc2121965204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409458#discussion_r3143569943
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordfence-cli/package.nix b/pkgs/by-name/wo/wordfence-cli/package.nix
> @@ -0,0 +1,91 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +  pkg-config,
> +  pcre,
> +  hyperscan,

Also a tracking issue, because we want to remove hyperscan.

https://github.com/NixOS/nixpkgs/issues/310772
