From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.mkimg: support openbsd partitions guids
Date: Fri, 08 Nov 2024 13:57:44 +0000
Message-ID: <353923.rc1834447554@nixpkgs.nixlore.dev>
In-Reply-To: <353923.patch.83f0e7c88157@nixpkgs.nixlore.dev>
References: <353923@nixpkgs.nixlore.dev> <353923.patch.83f0e7c88157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353923#discussion_r1834447554
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.1/mkimg-openbsd.patch b/pkgs/os-specific/bsd/freebsd/patches/14.1/mkimg-openbsd.patch
> @@ -0,0 +1,44 @@
> [...]
> +index ed3f008c394f..b4fb98682a4c 100644
> +--- a/usr.bin/mkimg/gpt.c
> ++++ b/usr.bin/mkimg/gpt.c
> +@@ -50,6 +50,7 @@ static mkimg_uuid_t gpt_uuid_freebsd_zfs = GPT_ENT_TYPE_FREEBSD_ZFS;
> + static mkimg_uuid_t gpt_uuid_mbr = GPT_ENT_TYPE_MBR;
> + static mkimg_uuid_t gpt_uuid_ms_basic_data = GPT_ENT_TYPE_MS_BASIC_DATA;
> + static mkimg_uuid_t gpt_uuid_prep_boot = GPT_ENT_TYPE_PREP_BOOT;
> ++static mkimg_uuid_t gpt_uuid_openbsd_ufs = GPT_ENT_TYPE_OPENBSD_DATA;

oh cool `GPT_ENT_TYPE_OPENBSD_DATA` already exists
