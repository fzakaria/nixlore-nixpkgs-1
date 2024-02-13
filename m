From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.qcodes: fix src, wheel version
Date: Tue, 13 Feb 2024 06:57:54 +0000
Message-ID: <288404.c1940527788@nixpkgs.nixlore.dev>
In-Reply-To: <288404@nixpkgs.nixlore.dev>
References: <288404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288404#issuecomment-1940527788
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > flaky test should be disabled and reported upstream
> 
> As a bunch of tests have this issue ([microsoft/Qcodes#5551](https://github.com/microsoft/Qcodes/issues/5551), [microsoft/Qcodes#5418](https://github.com/microsoft/Qcodes/issues/5418)), I don't think it's effective to simply disable one test here.

ok, then disable multiple tests? disabling flaky tests is discussed in https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md

[edit] x64 linux is now [failing](https://logs.ofborg.org/?key=nixos/nixpkgs.288404&attempt_id=cd0196c7-ff57-4511-b313-45ca7452ec9d) in a different location.
