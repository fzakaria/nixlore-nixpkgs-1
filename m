From: "zlepper" <zlepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Bump jetbrains 2024.2
Date: Thu, 15 Aug 2024 05:41:55 +0000
Message-ID: <334777.rc1717976155@nixpkgs.nixlore.dev>
In-Reply-To: <334777.patch.bf9408f91adc@nixpkgs.nixlore.dev>
References: <334777@nixpkgs.nixlore.dev> <334777.patch.bf9408f91adc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334777#discussion_r1717976155
X-GitHub-Login: zlepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
> @@ -3,34 +3,34 @@
> [...]
> -      "version": "2024.1 Public Preview",
> -      "sha256": "027cac4bfab747ef97f055b63eff8a69cefc32751fcca9510c3eccaf7c36b2be",
> -      "url": "https://download.jetbrains.com/aqua/aqua-241.15989.28.tar.gz",
> -      "build_number": "241.15989.28"
> +      "version": "2023.3 Public Preview",
> +      "sha256": "7fbc5565208acd0f4428c10823778c0d2bfd192e4cfce74ee2788477dacad5e0",
> +      "url": "https://download.jetbrains.com/aqua/aqua-233.14475.33.tar.gz",
> +      "build_number": "233.14475.33"

Looks like aqua is being downgraded for some reason. Furthermore latest build should be 242.20224.331. I think we need to switch to the Release channel now, at least looking at https://www.jetbrains.com/updates/updates.xml it looks like a "RELEASE" channel is now available and not just public preview.
