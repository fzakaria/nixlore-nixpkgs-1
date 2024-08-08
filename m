From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] openmpi & pmix: fix build & evaluation on Darwin
Date: Thu, 08 Aug 2024 04:58:48 +0000
Message-ID: <333016.c2274953855@nixpkgs.nixlore.dev>
In-Reply-To: <333016@nixpkgs.nixlore.dev>
References: <333016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333016#issuecomment-2274953855
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 333016` run on aarch64-darwin

Oh and BTW be careful with nixpkgs-review on these packages - if openmpi won't fail, you probably won't have patience to build tensorflow packages... See also https://github.com/Mic92/nixpkgs-review/issues/281 .
