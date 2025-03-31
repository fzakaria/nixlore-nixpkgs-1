From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixVersions.nix_2_27: init (and refactor _2_26)
Date: Mon, 31 Mar 2025 17:08:48 +0000
Message-ID: <394957.c2766857034@nixpkgs.nixlore.dev>
In-Reply-To: <394957@nixpkgs.nixlore.dev>
References: <394957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394957#issuecomment-2766857034
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also @roberth I am not sure we should deduplicate this hard? There is no guarantee each Nix version has the exact same components from one release to the next.
