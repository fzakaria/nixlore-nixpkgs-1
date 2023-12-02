From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Caffeine for aarch64_darwin
Date: Sat, 02 Dec 2023 03:18:47 +0000
Message-ID: <265848.c1837021079@nixpkgs.nixlore.dev>
In-Reply-To: <265848@nixpkgs.nixlore.dev>
References: <265848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265848#issuecomment-1837021079
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Caffeine](https://intelliscapesolutions.com/apps/caffeine) is only built for `x86_64-darwin`. You can check this by `Right-clicking the app -> Get Info`. You can however install it on `aarch64-darwin` by using `pkgsx86_64Darwin.caffeine`

https://github.com/NixOS/nixpkgs/assets/13267947/57ba844a-2b18-4ce1-aa6d-65e4ada143d2
