From: "MOZGIII" <MOZGIII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sat, 05 Apr 2025 22:04:20 +0000
Message-ID: <287923.c2781110482@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2781110482
X-GitHub-Login: MOZGIII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about how `unspecified` affects the merging, or what that all is about - but I see a great value in having exactly one way to represent the equivalent settings, as in parse them internally into a unified form where `'Namespace\\Key' = ...` is the same value as `Namespace = { Key = ... }`. Not sure if it can be done with nix - but it would resolve another potential footgun with merging settings declared in unrelated places.
My 2 cents.
