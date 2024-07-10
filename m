From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miniupnpc: 2.2.7 -> 2.2.8 , support static build
Date: Wed, 10 Jul 2024 08:42:43 +0000
Message-ID: <325273.c2219914870@nixpkgs.nixlore.dev>
In-Reply-To: <325273@nixpkgs.nixlore.dev>
References: <325273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325273#issuecomment-2219914870
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I genuinely don't know, it's touching a pretty core part of the API, so someone needs to investigate the real impact and see if the affected packages can be patched. If not, maybe we should just hold off on updating this.
