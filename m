From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow providing a finalAttrs function
Date: Mon, 13 Jan 2025 01:42:02 +0000
Message-ID: <370232.c2586033114@nixpkgs.nixlore.dev>
In-Reply-To: <370232@nixpkgs.nixlore.dev>
References: <370232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370232#issuecomment-2586033114
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rewritten almost everything to use overlays for handling args. The only issue I have right now is that I cannot call `clearArgs` inside an overlay. Maybe setting all those values to null? Doesn't sound right...
