From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqt5_sip: 12.11.0 -> 12.13.0
Date: Thu, 14 Dec 2023 12:50:52 +0000
Message-ID: <273914.c1855794917@nixpkgs.nixlore.dev>
In-Reply-To: <273914@nixpkgs.nixlore.dev>
References: <273914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273914#issuecomment-1855794917
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt , in https://github.com/NixOS/nixpkgs/issues/273561 we found that  `python3Packages.pyqt5_sip` 12.11.0  and `python3Packages.sip` 6.7.12 are not compatible. We have those incompatible versions in  `nixos-23.11` as well. Is it possible to backport  `pyqt5_sip` 12.11.0 to `nixos-23.11` ? I believe many packages must be affected by this problem.
