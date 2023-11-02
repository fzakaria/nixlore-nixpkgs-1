From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joycond-cemuhook: init at unstable-2023-08-09
Date: Thu, 02 Nov 2023 07:57:19 +0000
Message-ID: <264419.rc1379713983@nixpkgs.nixlore.dev>
In-Reply-To: <264419.rc1379685782@nixpkgs.nixlore.dev>
References: <264419@nixpkgs.nixlore.dev> <264419.rc1379685782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264419#discussion_r1379713983
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/joycond-cemuhook/default.nix b/pkgs/os-specific/linux/joycond-cemuhook/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    evdev
> +    pyudev
> +    termcolor
> +    setuptools
> +    setuptools-git-versioning
> +    setuptools-git
> +    wheel
> +  ];

Oh huh I didn't know there were docs for this! Thank you! I didn't know how many of the dependencies were runtime or build-time, since I didn't write the original application. I'll fix this.
