From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: apply eventfd free patch
Date: Wed, 15 Jan 2025 18:53:26 +0000
Message-ID: <373692.c2593708319@nixpkgs.nixlore.dev>
In-Reply-To: <373692@nixpkgs.nixlore.dev>
References: <373692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373692#issuecomment-2593708319
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s possible we could patch `curl` only as used in certain dependencies like Nix in the meantime as you suggested. I think Nix rebuilds can just about go to `master`, though they do rebuild a bunch of NixOS tests.
