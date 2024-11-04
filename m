From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix custom hardening settings when using `__structuredAttrs = true;`
Date: Mon, 04 Nov 2024 09:24:24 +0000
Message-ID: <353142.c2454192814@nixpkgs.nixlore.dev>
In-Reply-To: <353142@nixpkgs.nixlore.dev>
References: <353142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353142#issuecomment-2454192814
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fyi that there will be a fat rebuild on staging that needs to land in 24.11.

Rebuilding everything is fine.  I think we had a stdenv rebuild in `master..staging` already anyway.  Now it's primarily being careful about possible regressions ;-)
