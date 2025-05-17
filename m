From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mopidy: pipewire dependency not available in macOS
Date: Sat, 17 May 2025 11:35:29 +0000
Message-ID: <407759.c2888325425@nixpkgs.nixlore.dev>
In-Reply-To: <407759@nixpkgs.nixlore.dev>
References: <407759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407759#issuecomment-2888325425
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other issue is that `gupnp_1_6` is broken on darwin, but is required by libnice, which is required by `gst-plugins-bad`, so the fix is not as trivial.
