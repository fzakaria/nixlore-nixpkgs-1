From: "tmarkov" <tmarkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Wed, 02 Oct 2024 15:13:27 +0000
Message-ID: <345940.r2343214695@nixpkgs.nixlore.dev>
In-Reply-To: <345940@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#pullrequestreview-2343214695
X-GitHub-Login: tmarkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, I've actually been thinking to try out authenik, so maybe this module will push me to do it :D.

You've left some `immich` in the docs.

Also, I notice that `cfg.user` if not used for the authentik systemd service, instead it's `"authentik"` there.
