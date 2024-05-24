From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-keyring: support cross compilation
Date: Fri, 24 May 2024 02:22:44 +0000
Message-ID: <311773.c2128372739@nixpkgs.nixlore.dev>
In-Reply-To: <311773@nixpkgs.nixlore.dev>
References: <311773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311773#issuecomment-2128372739
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was able to clean up this patch a bit by removing `autoreconfHook`. rebuilt for native x86_64-linux and cross aarch64-multiplatform, seems to be working just as well.
