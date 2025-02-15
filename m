From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcode-intel: enable building on platforms other than x86_64-linux
Date: Sat, 15 Feb 2025 17:15:56 +0000
Message-ID: <380722.c2661009303@nixpkgs.nixlore.dev>
In-Reply-To: <380722@nixpkgs.nixlore.dev>
References: <380722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380722#issuecomment-2661009303
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's your usecase? What's the advantage here?

I've got a low-powered x86-64 machine and an aarch64 build machine I am building from. Kind of an unusual use case, as it's usually the other way around, but this change is the last piece  that allows for the nixos config to cross compile properly, and should be a no-op for native builds
