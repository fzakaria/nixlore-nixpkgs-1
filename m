From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] chromium: remove internal widevine drv in favor of `widevine-cdm`
Date: Mon, 13 May 2024 00:50:52 +0000
Message-ID: <311211.c2106444262@nixpkgs.nixlore.dev>
In-Reply-To: <311211@nixpkgs.nixlore.dev>
References: <311211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311211#issuecomment-2106444262
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully played DRM protected content using this backport.

I had some doubt whether this works on stable as-is because `widevine-cdm` is one version behind the one we have on unstable, but everything seems to work just fine :)
