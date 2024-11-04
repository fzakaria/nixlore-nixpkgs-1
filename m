From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: use new darwin SDK pattern
Date: Mon, 04 Nov 2024 19:53:43 +0000
Message-ID: <353685.r2413988962@nixpkgs.nixlore.dev>
In-Reply-To: <353685@nixpkgs.nixlore.dev>
References: <353685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353685#pullrequestreview-2413988962
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It does indeed build and run (btw, you can use Rosetta 2 to use any `aarch64-darwin` machine as an `x86_64-darwin` builder; that’s how ofborg and Hydra work).

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
