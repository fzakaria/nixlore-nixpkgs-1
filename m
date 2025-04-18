From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devpod-desktop: refactor; devpod{,-desktop}: 0.5.20 -> 0.6.15
Date: Fri, 18 Apr 2025 22:37:31 +0000
Message-ID: <341884.c2816306907@nixpkgs.nixlore.dev>
In-Reply-To: <341884@nixpkgs.nixlore.dev>
References: <341884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341884#issuecomment-2816306907
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you do cherry-pick mind replacing the `rec` with `finalAttrs` and remove `meta with lib` usage?
