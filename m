From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Fix cross for most versions
Date: Sat, 23 Nov 2024 17:24:00 +0000
Message-ID: <353952.c2495548111@nixpkgs.nixlore.dev>
In-Reply-To: <353952@nixpkgs.nixlore.dev>
References: <353952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353952#issuecomment-2495548111
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did try to build on staging, where I already added "-Wno-error=int-conversion" "-Wno-error=incompatible-pointer-types" (GCC 14) to even get that far.
