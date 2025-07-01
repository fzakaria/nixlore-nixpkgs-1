From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Tue, 01 Jul 2025 16:30:51 +0000
Message-ID: <419604.c3024746828@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3024746828
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't know if yarn is easier to build w/ nixpkgs.

There's mkYarnPackage, so that would be a lot easier

We would need to get a yarn.lock committed upstream, as putting it in nixpkgs is probably not okay (@thdxr would y'all be okay with that?)

https://nixos.org/manual/nixpkgs/stable/#javascript-upstream-package-manager
