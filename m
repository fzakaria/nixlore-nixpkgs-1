From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: reimplement enableRealtime and disable it by default
Date: Sat, 04 Nov 2023 16:28:52 +0000
Message-ID: <265448.r1713819770@nixpkgs.nixlore.dev>
In-Reply-To: <265448@nixpkgs.nixlore.dev>
References: <265448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265448#pullrequestreview-1713819770
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm fine with having an option for this, but https://github.com/NixOS/nixpkgs/pull/265358#pullrequestreview-1713798736 made me realise that it's not specific to Sway at all, so if we're going to have it, it shouldn't live in the Sway module.

(And other people seem unkeen on having an option at all…)
