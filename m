From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-envtest: init at 0.18.2
Date: Sat, 11 May 2024 18:05:59 +0000
Message-ID: <307690.r2051241340@nixpkgs.nixlore.dev>
In-Reply-To: <307690@nixpkgs.nixlore.dev>
References: <307690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307690#pullrequestreview-2051241340
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for packaging it!

Tested on `aarch64-darwin` with sandbox enabled, tests require the loopback network, could you set the attribute `__darwinAllowLocalNetworking = true;`, please?
