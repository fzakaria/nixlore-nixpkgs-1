From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {earbuds,espanso,evebox,elmPackages.elm-test-rs}: use fetchCargoVendor
Date: Sat, 08 Mar 2025 18:24:27 +0000
Message-ID: <388183.c2708431222@nixpkgs.nixlore.dev>
In-Reply-To: <388183@nixpkgs.nixlore.dev>
References: <388183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388183#issuecomment-2708431222
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For espanso on aarch64-darwin, I'm running into https://github.com/NixOS/nixpkgs/issues/385366 unless I relax my sandbox. With a relaxed sandbox it builds.
