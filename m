From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: include UninstallMemAttrProtocol patch
Date: Thu, 26 Jun 2025 14:33:29 +0000
Message-ID: <420069.c3008715015@nixpkgs.nixlore.dev>
In-Reply-To: <420069@nixpkgs.nixlore.dev>
References: <420069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420069#issuecomment-3008715015
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What?

look at pr id 

> Is there an upstream edk2 report for this patch? If it's critical for some distributions, and both those distros are including it, I would hope to see it being upstreamed.

yes, but stalebot closed it https://github.com/tianocore/edk2/pull/10667


also just noticed that Dasharo reverts this completely, so it's also being done on actual hardware https://github.com/Dasharo/edk2/pull/236
