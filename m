From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ebpf-usb python application
Date: Mon, 08 Jan 2024 02:00:58 +0000
Message-ID: <279488.rc1444121430@nixpkgs.nixlore.dev>
In-Reply-To: <279488.r1807944383@nixpkgs.nixlore.dev>
References: <279488@nixpkgs.nixlore.dev> <279488.r1807944383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279488#discussion_r1444121430
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ebpf-usb/default.nix b/pkgs/os-specific/linux/ebpf-usb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    hexdump
> +  ];
> +
> +  # Disable the build phase as there is no setup.py in this project
> +  dontBuild = true;
> +
> +  pythonVersion = lib.versions.majorMinor python3Packages.python.version;

```suggestion
```

It's better to let-block this.
