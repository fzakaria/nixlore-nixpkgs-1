From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: build from source
Date: Wed, 17 Jul 2024 19:50:41 +0000
Message-ID: <327592.c2234128295@nixpkgs.nixlore.dev>
In-Reply-To: <327592@nixpkgs.nixlore.dev>
References: <327592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327592#issuecomment-2234128295
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend avoiding Launch4j if possible, it's just unnecessary native code. I doubt launch4j-3.50-workdir-linux.jar would work on aarch64, it's more likely it's targeting i686.
