From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [24.05] linux_testing_bcachefs: fully deprecate in favor of 'linux_testing'
Date: Sun, 26 Nov 2023 18:40:26 +0000
Message-ID: <268394.rc1405457963@nixpkgs.nixlore.dev>
In-Reply-To: <268394.rc1405204542@nixpkgs.nixlore.dev>
References: <268394@nixpkgs.nixlore.dev> <268394.rc1405204542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268394#discussion_r1405457963
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
> @@ -1,46 +0,0 @@
> [...]
> -      maintainers = with lib.maintainers; [ davidak Madouura pedrohlc raitobezarius YellowOnion ];
> -    };
> -  } // argsOverride;
> -
> -  structuredExtraConfig = with lib.kernel; {
> -    BCACHEFS_FS = module;
> -    BCACHEFS_QUOTA = option yes;
> -    BCACHEFS_POSIX_ACL = option yes;

I'm not sure, but this might be best left to the user.
