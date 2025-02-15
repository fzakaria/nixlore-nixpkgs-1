From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ags: 2.2.1 -> 2.3.0
Date: Sat, 15 Feb 2025 17:35:20 +0000
Message-ID: <382321.rc1957162917@nixpkgs.nixlore.dev>
In-Reply-To: <382321.rc1957150468@nixpkgs.nixlore.dev>
References: <382321@nixpkgs.nixlore.dev> <382321.rc1957150468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382321#discussion_r1957162917
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/ags/package.nix b/pkgs/by-name/ag/ags/package.nix
> @@ -22,23 +21,15 @@
> [...]
> -    # refactor for better nix support
> -    (fetchpatch2 {
> -      url = "https://github.com/Aylur/ags/commit/17df94c576d0023185770f901186db427f2ec0a2.diff?full_index=1";
> -      hash = "sha256-tcoifkYmXjV+ZbeAFRHuk8cVmxWMrS64syvQMGGKAVA=";
> -    })
> -  ];
> -
>    vendorHash = "sha256-Pw6UNT5YkDVz4HcH7b5LfOg+K3ohrBGPGB9wYGAQ9F4=";

Nope, checked it
