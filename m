From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-07-15
Date: Wed, 23 Jul 2025 19:24:15 +0000
Message-ID: <425387.c3109852904@nixpkgs.nixlore.dev>
In-Reply-To: <425387@nixpkgs.nixlore.dev>
References: <425387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425387#issuecomment-3109852904
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, I see. Hopefully it is not that critical. This is only failure I ran into so far an given it wasn't discovered elsewhere I guess the problem could wait. One workaround is to set the derivation to use `noDumpEnvVars = 1`. As that logic is hidden behind that flag.
