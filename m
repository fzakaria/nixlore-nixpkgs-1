From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miniupnpc: 2.2.7 -> 2.2.8 , support static build
Date: Wed, 10 Jul 2024 08:33:42 +0000
Message-ID: <325273.c2219893740@nixpkgs.nixlore.dev>
In-Reply-To: <325273@nixpkgs.nixlore.dev>
References: <325273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325273#issuecomment-2219893740
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an API break: https://github.com/miniupnp/miniupnp/issues/758

Which is likely to affect most downstreams. Reverting until addressed in some way.
