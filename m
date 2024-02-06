From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Tue, 06 Feb 2024 22:23:51 +0000
Message-ID: <286522.rc1480611773@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478606684@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478606684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1480611773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/kconfigwidgets/default.nix b/pkgs/kde/frameworks/kconfigwidgets/default.nix
> @@ -0,0 +1,9 @@
> +{
> +  mkKdeDerivation,
> +  qttools,
> +}:
> +mkKdeDerivation {
> +  pname = "kconfigwidgets";
> +
> +  extraBuildInputs = [qttools];

Didn't know that. Is there a good way to know when to use which?
