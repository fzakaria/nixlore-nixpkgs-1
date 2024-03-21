From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: set -Dintel-xe-kmd=enabled
Date: Thu, 21 Mar 2024 17:13:20 +0000
Message-ID: <297343.c2013082238@nixpkgs.nixlore.dev>
In-Reply-To: <297343@nixpkgs.nixlore.dev>
References: <297343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297343#issuecomment-2013082238
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You still need to use modprobe to manually disable i915 loading and enable loading xe, this change would only enable building it in mesa so we have the option of trying it.
