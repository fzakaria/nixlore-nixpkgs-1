From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: switch to apple-sdk_13
Date: Wed, 30 Oct 2024 14:03:59 +0000
Message-ID: <351778.c2447278644@nixpkgs.nixlore.dev>
In-Reply-To: <351778@nixpkgs.nixlore.dev>
References: <351778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351778#issuecomment-2447278644
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangely I noticed tests started failing in accelerate-package, which depends on torch, after this change
