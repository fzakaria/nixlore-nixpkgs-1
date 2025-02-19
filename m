From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] themechanger: 0.12.0 -> 0.12.1
Date: Wed, 19 Feb 2025 23:27:48 +0000
Message-ID: <383257.c2669996217@nixpkgs.nixlore.dev>
In-Reply-To: <383257@nixpkgs.nixlore.dev>
References: <383257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383257#issuecomment-2669996217
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grepping `Gio.Settings.new` I guess there are still more to add? :thinking: 

(For example for `cinnamon-desktop`, things can happen to work due to e.g. `NIX_GSETTINGS_OVERRIDES_DIR`, but we can really change what to add to `gsettingsOverridePackages` depending on what e.g. `mint-artwork` is overriding and it can be hard to check downstreams one-by-one, so I would generally suggests explicitly adding them, to ensure they are picked up by the wrapper).
