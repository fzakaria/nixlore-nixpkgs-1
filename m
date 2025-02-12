From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Wed, 12 Feb 2025 01:51:55 +0000
Message-ID: <378966.r2610600481@nixpkgs.nixlore.dev>
In-Reply-To: <378966@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#pullrequestreview-2610600481
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Two blocking comments (one about leaking secrets into the store, and one about this `matrixRooms` option). The rest are nits. Otherwise, looks great!
