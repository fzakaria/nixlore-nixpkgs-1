From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nhost-cli: 1.24.5 -> 1.27.0
Date: Fri, 08 Nov 2024 22:07:51 +0000
Message-ID: <352589.c2465824734@nixpkgs.nixlore.dev>
In-Reply-To: <352589@nixpkgs.nixlore.dev>
References: <352589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352589#issuecomment-2465824734
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> change mainProgram to "nhost-cli" to avoid conflicts with [nhost](https://github.com/nhost/nhost)

What conflict? Does nhost also generate a `nhost` binary? That looks like a javascript library and postgresql database. Upstream docs also reference the generated binary from this as just `nhost` https://github.com/nhost/cli?tab=readme-ov-file#build-from-source
