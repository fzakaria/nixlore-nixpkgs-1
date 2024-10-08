From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inxi: 3.3.35-1 -> 3.3.36-1
Date: Tue, 08 Oct 2024 18:57:25 +0000
Message-ID: <343209.rc1792365616@nixpkgs.nixlore.dev>
In-Reply-To: <343209.patch.d3067155fc51@nixpkgs.nixlore.dev>
References: <343209@nixpkgs.nixlore.dev> <343209.patch.d3067155fc51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343209#discussion_r1792365616
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inxi/package.nix b/pkgs/by-name/in/inxi/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +      system hardware, CPU, drivers, Xorg, Desktop, Kernel, gcc version(s),
> +      Processes, RAM usage, and a wide variety of other useful information.
> +    '';
> +    homepage = "https://smxi.org/docs/inxi.htm";
> +    changelog = "https://codeberg.org/smxi/inxi/src/tag/${finalAttrs.version}/inxi.changelog";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.unix;
> +    maintainers = [ ];

Hi, this is more an invitation than a request for change.

If you feel like maintaining this package adding yourself here will allow you to use the merge-bot to merge changes to this package now that it is in by-name
