From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gossip: add missing wayland-scanner dependency
Date: Sun, 08 Sep 2024 02:52:07 +0000
Message-ID: <339552.r2288440807@nixpkgs.nixlore.dev>
In-Reply-To: <339552@nixpkgs.nixlore.dev>
References: <339552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339552#pullrequestreview-2288440807
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you also try adding `darwin.apple_sdk.frameworks.Cocoa` to `buildInputs`?
