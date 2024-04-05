From: "eriedaberrie" <eriedaberrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncyomi: init at 0.3.8
Date: Fri, 05 Apr 2024 04:19:22 +0000
Message-ID: <301155.c2038885116@nixpkgs.nixlore.dev>
In-Reply-To: <301155@nixpkgs.nixlore.dev>
References: <301155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301155#issuecomment-2038885116
X-GitHub-Login: eriedaberrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback. Thoughts on using pnpmDeps as an environment variable in the build script instead of a recursive binding? It'd presumably make overriding the package easier, seeing as how buildGoModule doesn't seem to offer a way to get the final attributes within the derivation.
