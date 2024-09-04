From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: be nicer when overrideAttrs clears passthru
Date: Wed, 04 Sep 2024 08:20:06 +0000
Message-ID: <339042.c2328218996@nixpkgs.nixlore.dev>
In-Reply-To: <339042@nixpkgs.nixlore.dev>
References: <339042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339042#issuecomment-2328218996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The complete code puts a static asset into passthru. Since the original package has not passthru, being required to merge it felt unintuitive.
