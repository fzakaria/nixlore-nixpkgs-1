From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: peazip: remove/replace archiver dependency (CVE-2024-0406)
Date: Fri, 17 Jan 2025 14:24:58 +0000
Message-ID: <374507.c2598482762@nixpkgs.nixlore.dev>
In-Reply-To: <374507@nixpkgs.nixlore.dev>
References: <374507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374507#issuecomment-2598482762
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so uh, going by the list in `archiver --help` without the .tar.<x> duplicate ones

- [x] .zip (supported by _7zz)
- [x] .tar (supported by gnutar)
- [x] .br (supported by brotli)
- [x] .bz2 (supported by bzip2)
- [ ] .sz (szip? but it's unfree ._.)
- [x] .zst (supported by zstd)
- [x] .rar (supported by _7zz)
- [x] .gz (supported by gzip)
- [x] .lz4 (supported by lz4)
- [x] .xz (supported by xz)
