From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licensed: 5.0.0 -> 5.0.4
Date: Wed, 28 May 2025 13:37:51 +0000
Message-ID: <411622.c2916398268@nixpkgs.nixlore.dev>
In-Reply-To: <411622@nixpkgs.nixlore.dev>
References: <411622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411622#issuecomment-2916398268
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, nothing special, just what the update script had: `rm Gemfile.lock gemset.nix && bundler lock --update && bundix`
