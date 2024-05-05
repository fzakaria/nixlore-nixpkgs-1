From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-envtest: init at 0.18.2
Date: Sun, 05 May 2024 11:15:39 +0000
Message-ID: <307690.rc1590281862@nixpkgs.nixlore.dev>
In-Reply-To: <307690.patch.e675e2406c43@nixpkgs.nixlore.dev>
References: <307690@nixpkgs.nixlore.dev> <307690.patch.e675e2406c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307690#discussion_r1590281862
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/setup-envtest/package.nix b/pkgs/by-name/se/setup-envtest/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  } + "/tools/setup-envtest";
> +
> +  vendorHash = "sha256-Xr5b/CRz/DMmoc4bvrEyAZcNufLIZOY5OGQ6yw4/W9k=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = with lib; {
> +    description = "Tool that manages binaries for envtest. It can be used to download new binaries, list currently installed and available ones, and clean up versions.";

```suggestion
    description = "Tool that manages binaries for envtest, allowing the download of new binaries, listing installed and available ones, and cleaning up versions";
```

`meta.description` must be just one sentence and not end with a period. ref: https://github.com/NixOS/nixpkgs/tree/master/pkgs#:~:text=Not%20end%20with%20a%20period%20(or%20any%20punctuation%20for%20that%20matter).
