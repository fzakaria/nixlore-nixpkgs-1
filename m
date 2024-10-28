From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-unwrapped: 1.9 -> 1.10
Date: Mon, 28 Oct 2024 07:43:08 +0000
Message-ID: <351752.c2440772038@nixpkgs.nixlore.dev>
In-Reply-To: <351752@nixpkgs.nixlore.dev>
References: <351752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351752#issuecomment-2440772038
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have removed swayidle and swaylock, as those are not used in the default config, but only mentioned as options. I can add them back if someone thinks it might break someone's config
