From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Nixos render docs split pages
Date: Wed, 21 May 2025 18:34:52 +0000
Message-ID: <409083.c2898881006@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083#issuecomment-2898881006
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's a draft PR, so I think most people will understand it's not ready yet.

About the issues I had with testing:

> devmode should handle this, though.

It didn't, I did as you said: `nix-shell --command devmode`. Should it open my browser to the right page automatically or something? Because it didn't. It's fine, I figured it out once I saw that the HTTP server was looking in the root of the output path, not in `$out/share/doc/nixos`...
