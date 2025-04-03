From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman}: 2025.02.10.00 -> 2025.04.21.00
Date: Thu, 03 Apr 2025 02:49:54 +0000
Message-ID: <395619.c2774247920@nixpkgs.nixlore.dev>
In-Reply-To: <395619@nixpkgs.nixlore.dev>
References: <395619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395619#issuecomment-2774247920
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on `staging` because of https://github.com/NixOS/nixpkgs/pull/393724#issuecomment-2774150336, but builds on `aarch64-darwin` and `aarch64-linux` on the head commit.
