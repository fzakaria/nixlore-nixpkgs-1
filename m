From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] houdini: fix fhsenv version
Date: Sat, 04 Jan 2025 17:10:07 +0000
Message-ID: <363168.c2571358239@nixpkgs.nixlore.dev>
In-Reply-To: <363168@nixpkgs.nixlore.dev>
References: <363168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363168#issuecomment-2571358239
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no build is failing - the main binary is now just running itself instead of running the wrapped binary because of a name collision.
this [PR](https://github.com/NixOS/nixpkgs/pull/370461) is now aiming to fix that
