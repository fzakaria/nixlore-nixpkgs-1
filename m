From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add Thinkpad NXP1001 NFC support using libnfc-nci and PC/SC
Date: Fri, 07 Feb 2025 14:33:57 +0000
Message-ID: <379118.rc1946625763@nixpkgs.nixlore.dev>
In-Reply-To: <379118.rc1946496709@nixpkgs.nixlore.dev>
References: <379118@nixpkgs.nixlore.dev> <379118.rc1946496709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379118#discussion_r1946625763
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nxp-pn5xx/default.nix b/pkgs/os-specific/linux/nxp-pn5xx/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "NXP's NFC Open Source Kernel mode driver with ACPI configuration support";
> +    homepage = "https://github.com/jr64/nxp-pn5xx";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ stargate01 ];
> +    platforms = platforms.linux;
> +  };

Thank you for bringing this up, this is a upstream problem with the kernel module which I will address before merging this PR. See https://github.com/jr64/nxp-pn5xx/pull/6 .
