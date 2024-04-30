From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 2.11.5 -> 2.11.7
Date: Tue, 30 Apr 2024 17:13:32 +0000
Message-ID: <307976.c2086056852@nixpkgs.nixlore.dev>
In-Reply-To: <307976@nixpkgs.nixlore.dev>
References: <307976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307976#issuecomment-2086056852
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in 2.11.6:
* CVE-2024-32041 [Low[ OutOfBound Read in zgfx_decompress_segment
* CVE-2024-32039 [Moderate] Integer overflow & OutOfBound Write in clear_decompress_residual_data
* CVE-2024-32040 [Low] integer underflow in nsc_rle_decode
* CVE-2024-32458 [Low] OutOfBound Read in planar_skip_plane_rle
* CVE-2024-32459 [Low] OutOfBound Read in ncrush_decompress
* CVE-2024-32460 [Low] OutOfBound Read in interleaved_decompress

2.11.7 fixes issues found via fuzzing.

https://github.com/FreeRDP/FreeRDP/blob/2.11.7/ChangeLog
