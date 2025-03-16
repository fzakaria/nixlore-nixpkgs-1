From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnu-efi: 3.0.18 -> 4.0.0, adopt, modernise; gnu-efi_3: init at 3.0.19
Date: Sun, 16 Mar 2025 11:32:32 +0000
Message-ID: <388761.rc1997565585@nixpkgs.nixlore.dev>
In-Reply-To: <388761.patch.4d057a792466@nixpkgs.nixlore.dev>
References: <388761@nixpkgs.nixlore.dev> <388761.patch.4d057a792466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388761#discussion_r1997565585
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnu-efi_3/package.nix b/pkgs/by-name/gn/gnu-efi_3/package.nix

I am usually not a fan of overrideAttrs, on a major upgrade, to downgrade it. If both drv's diverge too much or if we add patches to the v4, it could break v3, as it inherits the patches too. But I suppose it's fine for now.
