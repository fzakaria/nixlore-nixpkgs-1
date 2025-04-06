From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Sun, 06 Apr 2025 21:14:39 +0000
Message-ID: <355053.c2781672068@nixpkgs.nixlore.dev>
In-Reply-To: <355053@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#issuecomment-2781672068
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built a prototype to convert the npm registry tar files to zipfiles with hashes matching the ones in the lockfile: https://cyberchaos.dev/yuka/yarn-zip

I still need to perform larger scale testing, but it generally seems to produce identical outputs to what is present in my yarn berry cache.

Thanks to flokli for partially funding this work.
