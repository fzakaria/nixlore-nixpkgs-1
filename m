From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: drop hard dependency on openconnect and cleanup plugin handling
Date: Sun, 29 Jun 2025 20:33:52 +0000
Message-ID: <421042.r2969434727@nixpkgs.nixlore.dev>
In-Reply-To: <421042@nixpkgs.nixlore.dev>
References: <421042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421042#pullrequestreview-2969434727
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is a good idea, we cannot ship every plug‐in under the sun by default. The error for connections that will break as a result of this seems good (naming the plug‐in explicitly). I am not sure if there is more we can do for migration. We could move his default into the GNOME/Plasma configurations or something, but I don’t know if it belongs there. It’d be good to have some idea of what plug‐ins other distros ship out of the box.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
