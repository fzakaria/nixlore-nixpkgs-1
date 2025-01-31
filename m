From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_xanmod_latest: Does not track latest version of xanmod kernel
Date: Fri, 31 Jan 2025 00:16:50 +0000
Message-ID: <378159.c2626000166@nixpkgs.nixlore.dev>
In-Reply-To: <378159@nixpkgs.nixlore.dev>
References: <378159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378159#issuecomment-2626000166
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is intended, it used to be the case that `linuxPackages_xanmod_latest` did track whatever was the higher number, but I have come to reconsider that as sometimes main would have the bigger number than edge, and edge would lag behind main, forcing me to swap variant names in the code just to keep track.

(we do not want a third kernel build as that would be another kernel and it's modules to test and go through the build farm)

so it was decided that only lts and main are available.

also https://github.com/NixOS/nixpkgs/pull/315478#issuecomment-2137207708 comes to mind
