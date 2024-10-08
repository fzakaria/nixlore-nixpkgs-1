From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Wolfram
Date: Tue, 08 Oct 2024 14:13:42 +0000
Message-ID: <347090.c2399976312@nixpkgs.nixlore.dev>
In-Reply-To: <347090@nixpkgs.nixlore.dev>
References: <347090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347090#issuecomment-2399976312
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good to me, but I think the OP wants also an alias as well? Or that the `mathematica` attribute will be aliased to `wolfram`? Or perhaps a slight modification to the `meta.description`? I'm not sure. The `name` used in the store is a minor detail in comparison to the attribute name IMO. think though that we should waste efforts on this now, as this is not urgent at all.

OTH, the `wolfram` keyword brings `mathematica` version 14.1.0 in a Nix search. I haven't read the [motivation blogpost linked by the OP](https://writings.stephenwolfram.com/2024/07/yet-more-new-ideas-and-new-functions-launching-version-14-1-of-wolfram-language-mathematica/#theres-now-a-unified-wolfram-app), but it seems as if the even developers of Mathematica themselves have fully transitioned to the new name, so I don't think we should make a stronger effort ourselves.
