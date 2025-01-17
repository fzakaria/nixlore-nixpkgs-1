From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: peazip: remove/replace archiver dependency (CVE-2024-0406)
Date: Fri, 17 Jan 2025 14:34:34 +0000
Message-ID: <374507.c2598502812@nixpkgs.nixlore.dev>
In-Reply-To: <374507@nixpkgs.nixlore.dev>
References: <374507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374507#issuecomment-2598502812
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uh, nope, all these packages are not needed. tar, xz, bzip2, gzip are still working without the archiver package (and the others that we already have dedicated packages for of course). arc does not work without archiver
