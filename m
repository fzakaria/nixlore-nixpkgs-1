From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Thu, 29 Feb 2024 14:15:52 +0000
Message-ID: <286522.c1971236979@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1971236979
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Volume controls should be handled by plasma-pa, not kmix, unless you're using raw ALSA, in which case don't.
