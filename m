From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Liquidsoap 2.2.5 -> 2.3.0
Date: Fri, 14 Feb 2025 05:54:46 +0000
Message-ID: <375385.c2658348933@nixpkgs.nixlore.dev>
In-Reply-To: <375385@nixpkgs.nixlore.dev>
References: <375385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375385#issuecomment-2658348933
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still trying to figure out why camlimages isnt recognized by the build script

IIUC, `liquidsoap` configure script looks for `camlimages.all_formats`, which has been removed in 5.0.5: https://gitlab.com/camlspotter/camlimages/-/commit/e45e157b82b5eabca99435169eadf9c700e41628
