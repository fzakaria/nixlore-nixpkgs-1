From: "judgeNotFound" <judgeNotFound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Package] Added DITA-OT Package
Date: Tue, 19 Mar 2024 13:46:46 +0000
Message-ID: <295432.rc1530403253@nixpkgs.nixlore.dev>
In-Reply-To: <295432.rc1529995784@nixpkgs.nixlore.dev>
References: <295432@nixpkgs.nixlore.dev> <295432.rc1529995784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295432#discussion_r1530403253
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dita-ot/package.nix b/pkgs/by-name/di/dita-ot/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    $out/bin/dita --version
> +    runHook postInstallCheck
> +  '';
> +
> +  meta = {
> +    homepage = "https://dita-ot.org";
> +    changelog = "https://www.dita-ot.org/dev/release-notes/#v${version}"
> +    description = "The open-source publishing engine for content authored in the Darwin Information Typing Architecture.";

Implemented 👍🏼
