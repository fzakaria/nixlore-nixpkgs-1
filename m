From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rspamd (on aarch64-linux)
Date: Thu, 02 Jan 2025 08:17:29 +0000
Message-ID: <370123.c2567411654@nixpkgs.nixlore.dev>
In-Reply-To: <370123@nixpkgs.nixlore.dev>
References: <370123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370123#issuecomment-2567411654
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A related commit in rspamd, https://github.com/rspamd/rspamd/commit/b01d5d5a5f6f8d272827f0b447971f0786fc30b7 (part of rspamd/rspamd#5239), also introduces a segfault on aarch64 when trying to print the name of the simdutf implementation currently in use. ~~I believe it might be worth filing an upstream issue against rspamd for that.~~

**Correction**: https://github.com/rspamd/rspamd/issues/5270 was found, https://github.com/rspamd/rspamd/commit/ccb45df90df60fae36b9438cfb2b0088e590306b fixes the issue, I recommend picking up this patch.
