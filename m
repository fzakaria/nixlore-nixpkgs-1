From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 4.9.3 -> 5.0.1
Date: Sat, 20 Apr 2024 10:49:18 +0000
Message-ID: <301553.c2067636095@nixpkgs.nixlore.dev>
In-Reply-To: <301553@nixpkgs.nixlore.dev>
References: <301553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301553#issuecomment-2067636095
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natsukium Sorry about that, if you're willing to try making a patch, I think this just needs the Linux-only dependencies to be made optional (e.g. with `// optionalAttrs`) in `substituteAll`.
