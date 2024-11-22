From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.hostPlatform.avx2Support not correctly detected
Date: Fri, 22 Nov 2024 15:18:11 +0000
Message-ID: <357766.c2493994985@nixpkgs.nixlore.dev>
In-Reply-To: <357766@nixpkgs.nixlore.dev>
References: <357766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357766#issuecomment-2493994985
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, my misunderstanding. Do you know if there is a recommended approach to building WITH native extensions? The application [under discussion](https://github.com/NixOS/nixpkgs/issues/357736?notification_referrer_id=NT_kwDOADPj8rMxMzQ3MDk1NTE5MjozNDAwNjkw#issuecomment-2492460572) does CPU inference and it can be a 10x multiple to performance.

It's a relatively small app, so even a way to disable the cache and require local compilation (with supported flags) would be useful.
