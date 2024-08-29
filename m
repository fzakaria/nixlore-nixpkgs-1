From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: 2024.07.12 -> 2024.08.23
Date: Thu, 29 Aug 2024 12:30:23 +0000
Message-ID: <338103.c2317517959@nixpkgs.nixlore.dev>
In-Reply-To: <338103@nixpkgs.nixlore.dev>
References: <338103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338103#issuecomment-2317517959
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it still requires only CMake 3.29, with it's the version shipped in nixpkgs, this is good: https://github.com/microsoft/vcpkg/blob/3508985146f1b1d248c67ead13f8f54be5b4f5da/scripts/vcpkgTools.xml#L32
