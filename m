From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: 2023 -> 2024
Date: Wed, 29 May 2024 07:15:31 +0000
Message-ID: <314295.c2136701464@nixpkgs.nixlore.dev>
In-Reply-To: <314295@nixpkgs.nixlore.dev>
References: <314295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314295#issuecomment-2136701464
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at [the build log], polyml (or at least the nix drv) expects `sysctl` to be present while building, for some reason?

[the build log]: https://logs.ofborg.org/?key=nixos/nixpkgs.314295&attempt_id=fc18b6ec-da96-4f3c-9f44-43d75b5432b9
