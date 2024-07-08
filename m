From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: Bring back feature detection based on enabled drivers
Date: Mon, 08 Jul 2024 07:20:15 +0000
Message-ID: <325449.c2213223465@nixpkgs.nixlore.dev>
In-Reply-To: <325449@nixpkgs.nixlore.dev>
References: <325449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325449#issuecomment-2213223465
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. IMO we should then make `galliumDrivers` to not be an input value to the package? Or we could also just add some `additionalGalliumDrivers`?
