From: "judgeNotFound" <judgeNotFound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Package] Added DITA-OT Package
Date: Wed, 20 Mar 2024 20:21:13 +0000
Message-ID: <295432.rc1532800481@nixpkgs.nixlore.dev>
In-Reply-To: <295432.rc1530790809@nixpkgs.nixlore.dev>
References: <295432@nixpkgs.nixlore.dev> <295432.rc1530790809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295432#discussion_r1532800481
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dita-ot/package.nix b/pkgs/by-name/di/dita-ot/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +    wrapProgram "$out/$name/bin/dita" \
> +      --prefix PATH : "${lib.makeBinPath [ jdk17 ]}" \
> +      --set-default JDK_HOME "$jdk17" \
> +      --set-default JAVA_HOME "$jdk17" \
> +      --set-default ANDROID_HOME "$jdk17"
> +
> +    ln -sf "$out/$name/bin/dita" "$out/bin/dita"

Implemented 👍🏼
