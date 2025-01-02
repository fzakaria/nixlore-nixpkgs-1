From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow providing a finalAttrs function
Date: Thu, 02 Jan 2025 16:02:23 +0000
Message-ID: <370232.c2568003846@nixpkgs.nixlore.dev>
In-Reply-To: <370232@nixpkgs.nixlore.dev>
References: <370232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370232#issuecomment-2568003846
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @ShamrockLee said, this is just a shorthad for `lib.fix`. Just using `lib.fix` is, IMO, perfectly acceptable if you don't want to use `rec`
