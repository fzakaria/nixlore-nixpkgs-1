From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libreoffice: use patched libxml2 to fix tests
Date: Sat, 07 Jun 2025 14:26:27 +0000
Message-ID: <414722.c2952558983@nixpkgs.nixlore.dev>
In-Reply-To: <414722@nixpkgs.nixlore.dev>
References: <414722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414722#issuecomment-2952558983
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emily and Alyssa have both said the libxml2 bug might be serious enough to warrant rebuilding now, instead of shipping the broken version, so we are tending towards https://github.com/NixOS/nixpkgs/pull/414734. Ultimately someone who can restart the Hydra jobset should press merge over there and make the followup decisions (whether to pull in the rest of staging).
