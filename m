From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl8852au: init at 70bdde2
Date: Sun, 17 Mar 2024 23:01:11 +0000
Message-ID: <279702.rc1527635308@nixpkgs.nixlore.dev>
In-Reply-To: <279702.patch.ac7cf005910f@nixpkgs.nixlore.dev>
References: <279702@nixpkgs.nixlore.dev> <279702.patch.ac7cf005910f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279702#discussion_r1527635308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8852au/default.nix b/pkgs/os-specific/linux/rtl8852au/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    rev = "70bdde265b9ab002daf11d4bea1a42baa8da4325";
> +    hash = "sha256-6ARS7/0iKYajpMH+f+jWDxIkPY9ZixJkk864oKom4l4=";
> +  };
> +
> +  nativeBuildInputs = [ bc nukeReferences ] ++ kernel.moduleBuildDependencies;
> +  hardeningDisable = [ "pic" "format" ];
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
