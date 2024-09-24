From: "Sytten" <Sytten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Caido
Date: Tue, 24 Sep 2024 20:57:30 +0000
Message-ID: <267005.c2372373400@nixpkgs.nixlore.dev>
In-Reply-To: <267005@nixpkgs.nixlore.dev>
References: <267005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267005#issuecomment-2372373400
X-GitHub-Login: Sytten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we have two packages now, I have not followed to much. What is currently possible from our side:
- Desktop: Linux (x86_64), MacOS (x86_64, aarch64)
- CLI: Linux (x86_64, aarch64), MacOS (x86_64, aarch64)

We will add the desktop aarch64 build next release. We also have an official doc for integrations: https://docs.caido.io/concepts/internals/download.html

We switched our download URLs + API to something officially supported.
