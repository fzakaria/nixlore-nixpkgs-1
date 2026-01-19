From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhwy: 1.0.7 -> 1.3.0, gcc15: backport aarch64 ICE on vreg split
Date: Mon, 19 Jan 2026 21:07:16 +0000
Message-ID: <320616.c3770121330@nixpkgs.nixlore.dev>
In-Reply-To: <320616@nixpkgs.nixlore.dev>
References: <320616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320616#issuecomment-3770121330
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `gcc-16` does not crash it any more. Probably got fixed. I'll try to find a fix.
> 
> Was already fixed in `gcc-15` branch (will be a part of upcoming `gcc-15.3.0`) as https://gcc.gnu.org/git/?p=gcc.git;a=commitdiff;h=d755aa03db0ad5b71ee7f39b09c92870789f2f00 (from http://gcc.gnu.org/PR120718 ).

`gcc` upstream already confirmed it's a known bug (https://gcc.gnu.org/PR123725#c3) and `highway` has a workaround after `1.3.0` release as https://github.com/google/highway/commit/5af21b8a9078330a3d7456d855e69245bb87bc7a . I'll try to pull it in downstream.
