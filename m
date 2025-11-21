From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: inputDerivation: fix for __structuredAttrs = true
Date: Fri, 21 Nov 2025 23:49:43 +0000
Message-ID: <368226.c3565018100@nixpkgs.nixlore.dev>
In-Reply-To: <368226@nixpkgs.nixlore.dev>
References: <368226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368226#issuecomment-3565018100
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly enough, `inputDerivation` with `__structuredAttrs` appears broken to me even with this PR. Here's a fix: https://github.com/NixOS/nixpkgs/pull/463882
