From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: add settings configuration option
Date: Mon, 07 Jul 2025 14:31:03 +0000
Message-ID: <393301.r2991582674@nixpkgs.nixlore.dev>
In-Reply-To: <393301@nixpkgs.nixlore.dev>
References: <393301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393301#pullrequestreview-2991582674
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good, just a few suggestions to changes. It's confusing that there's both `settingsPath` and `configPath` but Recyclarr uses the same terminology upstream as well, and I think it's best to keep this configuration similar to upstream.
