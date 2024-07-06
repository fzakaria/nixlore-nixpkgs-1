From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pico-sdk: add option to include submodules.
Date: Sat, 06 Jul 2024 14:59:17 +0000
Message-ID: <321786.c2211790309@nixpkgs.nixlore.dev>
In-Reply-To: <321786@nixpkgs.nixlore.dev>
References: <321786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321786#issuecomment-2211790309
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a somewhat more conservative approach than in #260566 as it only introduces the configuration, but leaves it default off. It also introduces the `finalAttrs` pattern.

Both of these give the user more flexibility in using this package, without modifying its current default behavior. I think changes that modify the behavior should be follow-up changes.
