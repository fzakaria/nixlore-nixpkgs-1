From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.2.4 -> 9.0.0
Date: Sat, 11 May 2024 20:21:48 +0000
Message-ID: <298097.c2106010749@nixpkgs.nixlore.dev>
In-Reply-To: <298097@nixpkgs.nixlore.dev>
References: <298097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298097#issuecomment-2106010749
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libvirt doesn't build (with sandbox enabled) on x86_64-darwin. It doesn't build on master

I have found Meson-based tests to be annoyingly unreliable on Darwin. Try using `sudo`. I have no idea why that does anything, but it often works for me.
