From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: Fix build
Date: Wed, 29 Jan 2025 16:08:31 +0000
Message-ID: <377696.c2622072239@nixpkgs.nixlore.dev>
In-Reply-To: <377696@nixpkgs.nixlore.dev>
References: <377696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377696#issuecomment-2622072239
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>By architecture related args if you mean --target no that's staying, that's added by limine's build system but stuff like hardening flags would not be added.

I mean I had access to a macbook for few hours in October so I tried to get it to build and as far as I remember it was because wrapper was adding march or something which was conflicting with --target. I might be wrong tho and I can't really verify this anymore
