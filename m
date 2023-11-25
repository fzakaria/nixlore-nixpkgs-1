From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxGTK32: fix console crash
Date: Sat, 25 Nov 2023 07:46:59 +0000
Message-ID: <269587.c1826246360@nixpkgs.nixlore.dev>
In-Reply-To: <269587@nixpkgs.nixlore.dev>
References: <269587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269587#issuecomment-1826246360
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if [wxWidgets/wxWidgets@8ea22b5#commitcomment-133381150](https://github.com/wxWidgets/wxWidgets/commit/8ea22b5e92bf46add0b20059f6e39a938858ff97#commitcomment-133381150) is relevant

Yes. Since the patch was already committed upstream, I would just use this one. This patch will be obsolete with the next version of wxWidgets either way
