From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.openai-triton: prevent from running ldconfig (one more way)
Date: Wed, 26 Jun 2024 15:52:40 +0000
Message-ID: <320888.c2192049353@nixpkgs.nixlore.dev>
In-Reply-To: <320888@nixpkgs.nixlore.dev>
References: <320888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320888#issuecomment-2192049353
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this in one of the linked issues and the `ldconfig -p` problem disappears
