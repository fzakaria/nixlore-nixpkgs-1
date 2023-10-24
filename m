From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pam_mktemp: init at 1.1.1
Date: Tue, 24 Oct 2023 21:24:43 +0000
Message-ID: <263047.rc1370830509@nixpkgs.nixlore.dev>
In-Reply-To: <263047.patch.8e2ba7deb01d@nixpkgs.nixlore.dev>
References: <263047@nixpkgs.nixlore.dev> <263047.patch.8e2ba7deb01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263047#discussion_r1370830509
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_mktemp/default.nix b/pkgs/os-specific/linux/pam_mktemp/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      url = "https://git.altlinux.org/gears/p/pam_mktemp.git?p=pam_mktemp.git;a=commitdiff_plain;h=bb2cee0c695d22310e5364c30d74bccb0dbf3205";
> +      hash = "sha256-TouysUVlNnl+m7lJ2VKPxUTYD2om1Jh5FEJ6NHMAI4U=";
> +    })
> +  ];
> +
> +  patchFlags = "-p2";
> +
> +  configurePhase = "";

Please use `dontConfigure = true` if you need to disable the configure phase.
