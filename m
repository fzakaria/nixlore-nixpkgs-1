From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa drivers problem and GLIBC version not found (wrong version)
Date: Fri, 08 Dec 2023 17:17:19 +0000
Message-ID: <263940.c1847550569@nixpkgs.nixlore.dev>
In-Reply-To: <263940@nixpkgs.nixlore.dev>
References: <263940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263940#issuecomment-1847550569
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, a single nixpkgs commit only has a single glibc (version).  And stable releases never do major glibc upgrades (like `GLIBC_2.38` to something else).
