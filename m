From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] headphones-toolbox: 0.0.5 -> 0.0.7
Date: Mon, 07 Apr 2025 02:03:32 +0000
Message-ID: <393404.c2781844237@nixpkgs.nixlore.dev>
In-Reply-To: <393404@nixpkgs.nixlore.dev>
References: <393404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393404#issuecomment-2781844237
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you point to nixpkgs guidelines where it instructs against `rec` or `let`?

The let in is fine but the rec is useless since your already using `finalAttrs`
https://github.com/NixOS/nixpkgs/issues/315337
