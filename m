From: "lavenderdotpet" <lavenderdotpet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Megasync_and_megacmd_refuse_to_build,_because_package_?= =?utf-8?q?=E2=80=98freeimage-unstable-2021-11-01=E2=80=99_is_marked_as_in?= =?utf-8?q?secure?=
Date: Sun, 31 Mar 2024 22:32:34 +0000
Message-ID: <290949.c2028934016@nixpkgs.nixlore.dev>
In-Reply-To: <290949@nixpkgs.nixlore.dev>
References: <290949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290949#issuecomment-2028934016
X-GitHub-Login: lavenderdotpet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we can fix this. I looked up the vulnerabilities and for examples [CVE-2021-40262](https://github.com/advisories/GHSA-ffv6-g99g-rj96) -> https://security-tracker.debian.org/tracker/CVE-2021-40262 -> https://sourceforge.net/p/freeimage/bugs/338/
> 
> is still open and the whole freeimage library seems half abandoned (?)

darn also causes issues for 
`trenchbroom`
and 
`slade`
