From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp: disable LTO
Date: Thu, 10 Jul 2025 23:01:20 +0000
Message-ID: <422814.c3059449425@nixpkgs.nixlore.dev>
In-Reply-To: <422814@nixpkgs.nixlore.dev>
References: <422814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422814#issuecomment-3059449425
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I found out that floorp didn't even have LTO enabled for their official builds in the first place: https://github.com/Floorp-Projects/Floorp-runtime/blob/3a69a9826f34fb44de9f6d010c9db721119135cd/.github/workflows/mozconfigs/linux64.mozconfig
