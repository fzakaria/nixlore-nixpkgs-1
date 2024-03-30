From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl8852au: init at 70bdde2
Date: Sat, 30 Mar 2024 12:07:19 +0000
Message-ID: <279702.rc1545319740@nixpkgs.nixlore.dev>
In-Reply-To: <279702.patch.ac7cf005910f@nixpkgs.nixlore.dev>
References: <279702@nixpkgs.nixlore.dev> <279702.patch.ac7cf005910f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279702#discussion_r1545319740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8852au/default.nix b/pkgs/os-specific/linux/rtl8852au/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    description = "Driver for Realtek 802.11ac, rtl8852au, provides the 8852au mod";
> +    homepage = "https://github.com/lwfinger/rtl8852au";
> +    license = licenses.gpl2Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ lonyelon ];

Please add yourself as a maintainer by adding an alphabetically sorted entry to `maintainers/maintainer-list.nix` and commit this change into a separate commit with the message ``maintainers: add NAME`` into this PR.
