From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Mon, 25 Nov 2024 21:56:45 +0000
Message-ID: <342961.c2499118190@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#issuecomment-2499118190
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am considering dropping myself from maintainer for just these packages for the same aforementioned reasons. I cannot commit myself to building and testing these packages, as my system is simply incapable of such a task, and I think it would be unwise for me to act as maintainer without being able to fulfill such a basic responsibility.

@Frontear Being maintainer does not require that you build all that needs rebuilding when changing the package.

It is fine if you only test e.g. the CLI, and let others use `nixpkgs-review` or ask them to tests e.g. GNOME integration. You don't have to build it all yourself. (Maintainers for other packages that cause much larger rebuilds, such as `gcc` or `glibc`, are also not required to test the entire world themselves.)
