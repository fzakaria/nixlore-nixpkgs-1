From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengist: 1.7.5 -> 1.8.3
Date: Tue, 26 Nov 2024 12:51:08 +0000
Message-ID: <354830.rc1858485039@nixpkgs.nixlore.dev>
In-Reply-To: <354830.patch.cb8dd4a8adc9@nixpkgs.nixlore.dev>
References: <354830@nixpkgs.nixlore.dev> <354830.patch.cb8dd4a8adc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354830#discussion_r1858485039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
> @@ -4,38 +4,37 @@
> [...]
> -    # follow https://github.com/thomiceli/opengist/pull/350 and remove here
> -    postFetch = ''
> -      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
> -    '';
> +    hash = "sha256-mx1RPDvoewSypwRRKZBImTC6119Nlz3JD212hxjNbNA=";
>    };
> +  jd' = lib.getExe jd-diff-patch;
> +  jq' = lib.getExe jq;

Prime is usually used for overriden packages. Maybe just inline those or export PATH with it?
