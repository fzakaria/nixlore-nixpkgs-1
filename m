From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpvScripts.evafast: init at 0-unstable-2024-02-09
Date: Sun, 05 May 2024 16:56:28 +0000
Message-ID: <309061.rc1590357487@nixpkgs.nixlore.dev>
In-Reply-To: <309061.patch.6bbb12cd8735@nixpkgs.nixlore.dev>
References: <309061@nixpkgs.nixlore.dev> <309061.patch.6bbb12cd8735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309061#discussion_r1590357487
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/evafast.nix b/pkgs/applications/video/mpv/scripts/evafast.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = with lib; {
> +    description = "Seeking and Hybrid fastforwarding like VHS";
> +    homepage = "https://github.com/po5/evafast";
> +    license = licenses.unfree; # no explicit licensing information available

Thanks for opening an issue upstream; it could be useful to link it here:
```suggestion
    license = licenses.unfree; # no license; see https://github.com/po5/evafast/issues/15
```
