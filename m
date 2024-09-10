From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghidra
Date: Tue, 10 Sep 2024 06:54:14 +0000
Message-ID: <340883.c2339818004@nixpkgs.nixlore.dev>
In-Reply-To: <340883@nixpkgs.nixlore.dev>
References: <340883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340883#issuecomment-2339818004
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this was broken by the [recent Gradle update](https://github.com/NixOS/nixpkgs/pull/327853#issuecomment-2241186440). Should be fixed [by next Ghidra release](https://github.com/NationalSecurityAgency/ghidra/issues/6724#issuecomment-2231850966).
