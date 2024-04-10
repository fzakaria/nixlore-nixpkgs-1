From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sponsorblock-minimal: replace sha256sum with nix store path
Date: Wed, 10 Apr 2024 07:03:16 +0000
Message-ID: <302938.c2046670744@nixpkgs.nixlore.dev>
In-Reply-To: <302938@nixpkgs.nixlore.dev>
References: <302938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302938#issuecomment-2046670744
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The formatting doesn't comply with [RFC 166](https://github.com/NixOS/rfcs/blob/master/rfcs/0166-nix-formatting.md), however. Would you please reformat the file using `nixfmt-rfc-style`?

Ah, sorry missed that comment. Do we now reformat packages in each pull request? I would have expect this to be rather a big PR where we reformat larger parts of nixpkgs, followed by some CI check.
