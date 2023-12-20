From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh: 0.10.5 -> 0.10.6
Date: Wed, 20 Dec 2023 09:28:00 +0000
Message-ID: <275250.c1864136323@nixpkgs.nixlore.dev>
In-Reply-To: <275250@nixpkgs.nixlore.dev>
References: <275250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275250#issuecomment-1864136323
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.libssh.org/2023/12/18/libssh-0-10-6-and-libssh-0-9-8-security-releases/
- CVE-2023-6004: Command injection using proxycommand
- CVE-2023-48795: Potential downgrade attack using strict kex
- CVE-2023-6918: Missing checks for return values of MD functions
