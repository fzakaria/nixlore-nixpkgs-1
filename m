From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Fri, 25 Apr 2025 17:54:17 +0000
Message-ID: <399404.c2831064761@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2831064761
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the work to get this merged, @yuyuyureka, very much appreciated!
I've been fighting with a lock file over in https://github.com/NixOS/nixpkgs/pull/392737 which this will make way easier.

Unfortunately, one of anki's deps (`license-checker-rseidelsohn`) hits a pathological case in the yarn-fetcher code, so I can't actually get the fetcher to complete.

I've filed an [issue upstream](https://cyberchaos.dev/yuka/yarn-berry-fetcher/-/issues/1), happy to instead file it over here on the `nixpkgs` repo if that seems better
