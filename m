From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf: use correct output files when used with dnsmasq
Date: Fri, 01 Nov 2024 02:34:11 +0000
Message-ID: <349320.c2451181592@nixpkgs.nixlore.dev>
In-Reply-To: <349320@nixpkgs.nixlore.dev>
References: <349320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349320#issuecomment-2451181592
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood
> `resolvconf` should be creating those dnsmasq config files.

Ahhh, I see, my bad, I'd mis-understood from dnsmasq's pre-start script touching them. This is just an issue with my specific setup after all.
